import 'dart:async';

import 'package:drift/drift.dart';

import '../../core/time/clock.dart';
import '../../core/utils/date_utils.dart';
import '../../database/app_database.dart';
import '../../database/outbox.dart';
import '../../features/water_log/data/water_log_repository.dart';
import 'notification_gateway.dart';
import 'notification_texts.dart';
import 'reminder_models.dart';
import 'reminder_planner.dart';

/// Result of a user action on a reminder.
enum ActionOutcome { applied, alreadyHandled, notAllowed }

/// The ReminderScheduler service: owns reminder events, applies DONE /
/// SNOOZE / SKIP, and keeps the OS notification queue equal to the
/// [ReminderPlanner]'s plan. Used both by the UI isolate and by the
/// background isolate that receives notification-action taps.
class ReminderEngine {
  ReminderEngine({
    required this.db,
    required this.gateway,
    this._clock = const SystemClock(),
    this._planner = const ReminderPlanner(),
  }) : _outbox = Outbox(db),
       _logs = WaterLogRepository(db, clock: _clock);

  final AppDatabase db;
  final NotificationGateway gateway;
  final Clock _clock;
  final ReminderPlanner _planner;
  final Outbox _outbox;
  final WaterLogRepository _logs;

  /// How many past days are back-filled into reminder history.
  static const maxBackfillDays = 7;

  Future<void> _queue = Future.value();

  /// Serialises engine operations inside this isolate.
  Future<T> _locked<T>(Future<T> Function() body) {
    final completer = Completer<T>();
    _queue = _queue.then((_) async {
      try {
        completer.complete(await body());
      } catch (e, st) {
        completer.completeError(e, st);
      }
    });
    return completer.future;
  }

  // ------------------------------------------------------------------ data

  Future<ProfileRow?> _profile() =>
      (db.select(db.profiles)..limit(1)).getSingleOrNull();

  Future<ReminderConfig> loadConfig(String profileId) async {
    final r = await (db.select(
      db.reminderSchedules,
    )..where((t) => t.profileId.equals(profileId))).getSingle();
    return configFromRow(r);
  }

  static ReminderConfig configFromRow(ReminderScheduleRow r) => ReminderConfig(
    enabled: r.enabled,
    startMinute: r.startMinute,
    endMinute: r.endMinute,
    intervalMinutes: r.intervalMinutes,
    repeatUntilDone: r.repeatUntilDone,
    repeatIntervalMinutes: r.repeatIntervalMinutes,
    maxRepeatCount: r.maxRepeatCount,
    snoozeMinutes: r.snoozeMinutes,
    quietEnabled: r.quietEnabled,
    quietStartMinute: r.quietStartMinute,
    quietEndMinute: r.quietEndMinute,
    weekendMode: WeekendMode.values.firstWhere(
      (m) => m.name == r.weekendMode,
      orElse: () => WeekendMode.same,
    ),
    weekendStartMinute: r.weekendStartMinute,
    weekendEndMinute: r.weekendEndMinute,
    weekendDays: r.weekendDays
        .split(',')
        .where((s) => s.trim().isNotEmpty)
        .map((s) => int.parse(s.trim()))
        .toSet(),
  );

  Future<ReminderEventRow?> event(String profileId, String day, int slot) =>
      (db.select(
            db.reminderEvents,
          )..where((t) => t.id.equals(Ids.reminderEvent(profileId, day, slot))))
          .getSingleOrNull();

  /// Creates the event row for a slot if it does not exist yet. The id is
  /// deterministic and (profile, day, slot) is unique, so concurrent callers
  /// in different isolates can never create two events for one reminder.
  Future<ReminderEventRow> _ensureEvent(
    String profileId,
    String day,
    int slot,
  ) async {
    final id = Ids.reminderEvent(profileId, day, slot);
    final now = _clock.now().toUtc();
    await db
        .into(db.reminderEvents)
        .insert(
          ReminderEventsCompanion.insert(
            id: id,
            profileId: profileId,
            localDate: day,
            slotMinute: slot,
            scheduledAt: MinuteOfDay.at(day, slot).toUtc(),
            createdAt: now,
            updatedAt: now,
          ),
          mode: InsertMode.insertOrIgnore,
        );
    return (db.select(
      db.reminderEvents,
    )..where((t) => t.id.equals(id))).getSingle();
  }

  Future<void> _setStatus(ReminderEventRow e, ReminderEventsCompanion c) async {
    await (db.update(db.reminderEvents)..where((t) => t.id.equals(e.id))).write(
      c.copyWith(updatedAt: Value(_clock.now().toUtc())),
    );
    await _outbox.enqueue(SyncTables.reminderEvents, e.id);
  }

  // --------------------------------------------------------------- actions

  /// DONE: the user confirms they drank. Records [amountMl] (defaults to the
  /// configured reminder amount), closes the reminder, cancels its pending
  /// repeats and re-plans (which also stops today's reminders if the target
  /// is now reached).
  Future<ActionOutcome> markDone(String day, int slot, {int? amountMl}) =>
      _locked(() async {
        final p = await _profile();
        if (p == null) return ActionOutcome.notAllowed;
        await _ensureEvent(p.id, day, slot);
        final amount = amountMl ?? await _defaultAmount(p.id);
        var outcome = ActionOutcome.applied;
        try {
          await db.transaction(() async {
            // Re-read inside the transaction: another isolate may have
            // confirmed this reminder a moment ago.
            final e = (await event(p.id, day, slot))!;
            if (e.status == ReminderStatus.done.code) {
              outcome = ActionOutcome.alreadyHandled;
              return;
            }
            await _recordDone(p.id, e, day, amount);
          });
        } on Exception catch (err) {
          // water_logs.reminder_event_id is UNIQUE: a concurrent DONE that
          // slipped past the check above lands here instead of logging twice.
          if (!err.toString().contains('UNIQUE')) rethrow;
          outcome = ActionOutcome.alreadyHandled;
        }
        if (outcome == ActionOutcome.alreadyHandled) return outcome;
        await _clearDelivered(day, slot);
        await _syncUnlocked();
        return ActionOutcome.applied;
      });

  Future<void> _recordDone(
    String profileId,
    ReminderEventRow e,
    String day,
    int amount,
  ) async {
    final log = await _logs.add(
      amountMl: amount,
      source: 'reminder',
      reminderEventId: e.id,
    );
    await _setStatus(
      e,
      ReminderEventsCompanion(
        status: Value(ReminderStatus.done.code),
        actedAt: Value(_clock.now().toUtc()),
        waterLogId: Value(log.id),
        amountMl: Value(amount),
        snoozedUntil: const Value(null),
      ),
    );
    await _logs.summaries.recompute(profileId, day);
  }

  /// SNOOZE: keeps the reminder open and alerts again after [minutes]
  /// (defaults to the configured snooze). Never adds water.
  Future<ActionOutcome> snooze(String day, int slot, {int? minutes}) =>
      _locked(() async {
        final p = await _profile();
        if (p == null) return ActionOutcome.notAllowed;
        final e = await _ensureEvent(p.id, day, slot);
        if (!ReminderStatus.parse(e.status).isOpen) {
          return ActionOutcome.alreadyHandled;
        }
        final config = await loadConfig(p.id);
        final mins = minutes ?? config.snoozeMinutes;
        await _setStatus(
          e,
          ReminderEventsCompanion(
            status: Value(ReminderStatus.snoozed.code),
            snoozeCount: Value(e.snoozeCount + 1),
            snoozedUntil: Value(_clock.now().add(Duration(minutes: mins))),
          ),
        );
        await _clearDelivered(day, slot);
        await _syncUnlocked();
        return ActionOutcome.applied;
      });

  /// SKIP: closes the reminder without adding water; the schedule simply
  /// continues with the next slot.
  Future<ActionOutcome> skip(String day, int slot) => _locked(() async {
    final p = await _profile();
    if (p == null) return ActionOutcome.notAllowed;
    final e = await _ensureEvent(p.id, day, slot);
    final s = ReminderStatus.parse(e.status);
    if (s == ReminderStatus.done || s == ReminderStatus.skipped) {
      return ActionOutcome.alreadyHandled;
    }
    await _setStatus(
      e,
      ReminderEventsCompanion(
        status: Value(ReminderStatus.skipped.code),
        actedAt: Value(_clock.now().toUtc()),
        snoozedUntil: const Value(null),
      ),
    );
    await _logs.summaries.recompute(p.id, day);
    await _clearDelivered(day, slot);
    await _syncUnlocked();
    return ActionOutcome.applied;
  });

  Future<int> _defaultAmount(String profileId) async {
    final s = await (db.select(
      db.hydrationSettings,
    )..where((t) => t.profileId.equals(profileId))).getSingle();
    return s.reminderAmountMl;
  }

  // ------------------------------------------------------------ reconcile

  /// Brings reminder events up to date with the clock:
  /// * creates events for slots whose time has passed (history),
  /// * marks open events of earlier days as MISSED,
  /// * marks an open event MISSED once the next slot has started,
  /// * marks open events GOAL_REACHED when today's target has been met.
  /// Never adds water and never demands missed quantities.
  Future<void> reconcile() => _locked(_reconcileUnlocked);

  Future<void> _reconcileUnlocked() async {
    final p = await _profile();
    if (p == null) return;
    final config = await loadConfig(p.id);
    final now = _clock.now();
    final today = DayKey.of(now);
    final prefs = await (db.select(
      db.userPreferences,
    )..where((t) => t.profileId.equals(p.id))).getSingle();
    final oldest = DayKey.addDays(today, -maxBackfillDays);
    var from = prefs.lastReconciledDate ?? today;
    if (from.compareTo(oldest) < 0) from = oldest;
    if (from.compareTo(today) > 0) from = today; // clock moved backwards

    final touched = <String>{};
    await db.transaction(() async {
      if (config.enabled) {
        for (final day in DayKey.range(from, today)) {
          for (final slot in config.slotsFor(day)) {
            if (MinuteOfDay.at(day, slot).isAfter(now)) break;
            await _ensureEvent(p.id, day, slot);
          }
        }
      }

      final open =
          await (db.select(db.reminderEvents)..where(
                (t) =>
                    t.profileId.equals(p.id) &
                    t.status.isIn([
                      ReminderStatus.pending.code,
                      ReminderStatus.snoozed.code,
                    ]) &
                    t.localDate.isSmallerOrEqualValue(today),
              ))
              .get();
      if (open.isNotEmpty) {
        final todayTotal = await _logs.totalFor(today);
        final target = await _todayTarget(p.id);
        final goalMet = todayTotal >= target;
        for (final e in open) {
          ReminderStatus? next;
          if (e.localDate.compareTo(today) < 0) {
            next = ReminderStatus.missed;
          } else if (goalMet) {
            next = ReminderStatus.goalReached;
          } else if (_superseded(config, e, now)) {
            next = ReminderStatus.missed;
          }
          if (next != null) {
            await _setStatus(
              e,
              ReminderEventsCompanion(status: Value(next.code)),
            );
            touched.add(e.localDate);
          }
        }
      }
      for (final day in touched) {
        await _logs.summaries.recompute(p.id, day);
      }
      await (db.update(db.userPreferences)..where((t) => t.id.equals(prefs.id)))
          .write(UserPreferencesCompanion(lastReconciledDate: Value(today)));
    });
  }

  bool _superseded(ReminderConfig config, ReminderEventRow e, DateTime now) {
    final slots = config.slotsFor(e.localDate);
    final later = slots.where((s) => s > e.slotMinute);
    final DateTime cutoff;
    if (later.isNotEmpty) {
      cutoff = MinuteOfDay.at(e.localDate, later.first);
    } else {
      final w = config.windowFor(e.localDate);
      cutoff = w == null
          ? MinuteOfDay.at(e.localDate, e.slotMinute)
          : MinuteOfDay.at(e.localDate, w.end).add(const Duration(minutes: 1));
    }
    // A snooze explicitly requested by the user is honoured until it fires.
    final snoozeUntil = e.snoozedUntil;
    if (snoozeUntil != null && snoozeUntil.isAfter(now)) return false;
    return !now.isBefore(cutoff);
  }

  Future<int> _todayTarget(String profileId) async {
    final s = await (db.select(
      db.hydrationSettings,
    )..where((t) => t.profileId.equals(profileId))).getSingle();
    return s.dailyTargetMl;
  }

  // ----------------------------------------------------------------- sync

  /// Reconciles events, computes the plan and makes the OS queue match it.
  /// Safe to call as often as needed (app start, resume, every log, every
  /// settings change, every notification action).
  Future<List<PlannedNotification>> sync() => _locked(() async {
    await _reconcileUnlocked();
    return _syncUnlocked();
  });

  Future<List<PlannedNotification>> preview() => _locked(() async {
    final p = await _profile();
    if (p == null) return const <PlannedNotification>[];
    return _plan(p.id);
  });

  Future<List<PlannedNotification>> _plan(String profileId) async {
    final config = await loadConfig(profileId);
    final now = _clock.now();
    final today = DayKey.of(now);
    final events =
        await (db.select(db.reminderEvents)..where(
              (t) =>
                  t.profileId.equals(profileId) &
                  t.localDate.isBiggerOrEqualValue(today),
            ))
            .get();
    return _planner.plan(
      config: config,
      now: now,
      todayTotalMl: await _logs.totalFor(today),
      todayTargetMl: await _todayTarget(profileId),
      events: events.map(
        (e) => EventState(
          day: e.localDate,
          slotMinute: e.slotMinute,
          status: ReminderStatus.parse(e.status),
          snoozedUntil: e.snoozedUntil?.toLocal(),
        ),
      ),
      horizonDays: gateway.horizonDays,
      maxNotifications: gateway.budget,
    );
  }

  Future<List<PlannedNotification>> _syncUnlocked() async {
    final p = await _profile();
    if (p == null) return const [];
    final plan = await _plan(p.id);
    final prefs = await (db.select(
      db.userPreferences,
    )..where((t) => t.profileId.equals(p.id))).getSingle();
    final texts = NotificationTexts.of(prefs.localeCode);
    final amount = await _defaultAmount(p.id);

    final config = await loadConfig(p.id);
    final desired =
        <int, (PlannedNotification, NotificationContent, ReminderPayload)>{};
    for (var i = 0; i < plan.length; i++) {
      final n = plan[i];
      PlannedNotification? nextSame;
      for (var j = i + 1; j < plan.length; j++) {
        if (plan[j].eventKey == n.eventKey) {
          nextSame = plan[j];
          break;
        }
      }
      final content = NotificationContent(
        title: texts.title(
          isRepeat:
              n.kind == PlannedKind.repeat ||
              n.kind == PlannedKind.snoozeRepeat,
          isSnooze: n.kind == PlannedKind.snooze,
        ),
        body: texts.body(amount),
        actionDone: texts.actionDone(amount),
        actionSnooze: texts.actionSnooze(config.snoozeMinutes),
        actionSkip: texts.actionSkip,
        channelName: texts.channelName,
        channelDescription: texts.channelDescription,
        timeoutAfter: nextSame?.fireAt.difference(n.fireAt),
      );
      final fingerprint = [
        n.fireAt.toIso8601String(),
        gateway.timeZoneName,
        content.title,
        content.body,
        content.actionSnooze,
        content.timeoutAfter?.inMinutes,
      ].join('|');
      desired[n.id] = (
        n,
        content,
        ReminderPayload(
          day: n.day,
          slotMinute: n.slotMinute,
          sequence: n.sequence,
          fingerprint: fingerprint,
        ),
      );
    }

    final pending = await gateway.pending();
    final pendingById = <int, ReminderPayload?>{
      for (final o in pending) o.id: ReminderPayload.decode(o.payload),
    };

    // Cancel what should no longer exist (or is stale).
    for (final entry in pendingById.entries) {
      final want = desired[entry.key];
      final isOurs = entry.value != null;
      if (!isOurs) continue;
      if (want == null || want.$3.fingerprint != entry.value!.fingerprint) {
        await gateway.cancel(entry.key);
      }
    }
    // Schedule what is missing.
    for (final entry in desired.entries) {
      final have = pendingById[entry.key];
      if (have != null && have.fingerprint == entry.value.$3.fingerprint) {
        continue;
      }
      await gateway.schedule(entry.value.$1, entry.value.$2, entry.value.$3);
    }

    await _tidyDelivered(p.id);
    return plan;
  }

  /// Removes delivered notifications from the tray for reminders that are no
  /// longer open, and keeps only the newest alert for each open reminder.
  Future<void> _tidyDelivered(String profileId) async {
    final delivered = await gateway.delivered();
    final newestBySlot = <String, OsNotification>{};
    for (final o in delivered) {
      final pl = ReminderPayload.decode(o.payload);
      if (pl == null) continue;
      final e = await event(profileId, pl.day, pl.slotMinute);
      final open = e == null || ReminderStatus.parse(e.status).isOpen;
      if (!open) {
        await gateway.cancel(o.id);
        continue;
      }
      final prev = newestBySlot[pl.eventKey];
      if (prev == null) {
        newestBySlot[pl.eventKey] = o;
      } else {
        final older = (prev.id < o.id) ? prev : o;
        newestBySlot[pl.eventKey] = (prev.id < o.id) ? o : prev;
        await gateway.cancel(older.id);
      }
    }
  }

  Future<void> _clearDelivered(String day, int slot) async {
    final ids = NotificationIds.allFor(day, slot).toSet();
    for (final o in await gateway.delivered()) {
      if (ids.contains(o.id)) await gateway.cancel(o.id);
    }
  }

  /// Cancels every reminder notification (used when reminders are disabled
  /// or the account is deleted).
  Future<void> cancelAll() => _locked(() async {
    for (final o in await gateway.pending()) {
      if (ReminderPayload.decode(o.payload) != null) {
        await gateway.cancel(o.id);
      }
    }
    for (final o in await gateway.delivered()) {
      if (ReminderPayload.decode(o.payload) != null) {
        await gateway.cancel(o.id);
      }
    }
  });
}
