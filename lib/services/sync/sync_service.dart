import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../core/time/clock.dart';
import '../../database/app_database.dart';
import '../../database/outbox.dart';
import '../../features/water_log/data/daily_summary_service.dart';
import 'remote_store.dart';

class SyncResult {
  const SyncResult({this.pushed = 0, this.pulled = 0, this.failed = 0});
  final int pushed;
  final int pulled;
  final int failed;
  @override
  String toString() =>
      'SyncResult(pushed $pushed, pulled $pulled, failed $failed)';
}

/// Offline-first synchronisation between the local SQLite database and
/// Supabase.
///
/// * Every local change is recorded in the `sync_queue` outbox (see
///   [Outbox]); [push] uploads them with idempotent upserts, so retries never
///   create duplicates.
/// * [pull] downloads rows changed since the last pull.
/// * Conflicts are resolved last-write-wins on `updated_at`, on both sides
///   (the server additionally rejects stale writes with a trigger).
/// * Remote rows are owned by `user_id` = the Supabase auth user and are
///   protected by Row Level Security.
/// * Singletons (settings, schedule, preferences) and day/slot-keyed rows
///   (summaries, reminder events) are matched by their natural keys, so two
///   devices never create duplicates for the same day or slot.
class SyncService {
  SyncService(this.db, this.remote, {this._clock = const SystemClock()})
    : _outbox = Outbox(db),
      _summaries = DailySummaryService(db, clock: _clock);

  final AppDatabase db;
  final RemoteStore remote;
  final Clock _clock;
  final Outbox _outbox;
  final DailySummaryService _summaries;

  bool _running = false;

  static const _pushOrder = [
    SyncTables.profiles,
    SyncTables.hydrationSettings,
    SyncTables.reminderSchedules,
    SyncTables.userPreferences,
    SyncTables.containers,
    SyncTables.waterLogs,
    SyncTables.reminderEvents,
    SyncTables.dailySummaries,
  ];

  static const _conflictKeys = {
    SyncTables.profiles: 'id',
    SyncTables.hydrationSettings: 'user_id',
    SyncTables.reminderSchedules: 'user_id',
    SyncTables.userPreferences: 'user_id',
    SyncTables.containers: 'id',
    SyncTables.waterLogs: 'id',
    SyncTables.reminderEvents: 'user_id,local_date,slot_minute',
    SyncTables.dailySummaries: 'user_id,local_date',
  };

  Future<ProfileRow> _profile() =>
      (db.select(db.profiles)..limit(1)).getSingle();

  /// Queues every local row for upload — used when a guest signs in so their
  /// existing history is backed up.
  Future<void> enqueueEverything() async {
    final p = await _profile();
    await _outbox.enqueue(SyncTables.profiles, p.id);
    for (final r in await db.select(db.hydrationSettings).get()) {
      await _outbox.enqueue(SyncTables.hydrationSettings, r.id);
    }
    for (final r in await db.select(db.reminderSchedules).get()) {
      await _outbox.enqueue(SyncTables.reminderSchedules, r.id);
    }
    for (final r in await db.select(db.userPreferences).get()) {
      await _outbox.enqueue(SyncTables.userPreferences, r.id);
    }
    for (final r in await db.select(db.containers).get()) {
      await _outbox.enqueue(SyncTables.containers, r.id);
    }
    for (final r in await db.select(db.waterLogs).get()) {
      await _outbox.enqueue(SyncTables.waterLogs, r.id);
    }
    for (final r in await db.select(db.reminderEvents).get()) {
      await _outbox.enqueue(SyncTables.reminderEvents, r.id);
    }
    for (final r in await db.select(db.dailySummaries).get()) {
      await _outbox.enqueue(SyncTables.dailySummaries, r.id);
    }
  }

  /// Full cycle: pull first (so stale local rows don't overwrite newer cloud
  /// data), then push the outbox.
  Future<SyncResult> syncNow({bool preferRemote = false}) async {
    if (_running) return const SyncResult();
    final p = await _profile();
    final uid = p.remoteUserId;
    if (uid == null) return const SyncResult();
    _running = true;
    try {
      final pulled = await pull(uid, preferRemote: preferRemote);
      final (pushed, failed) = await push(uid);
      return SyncResult(pushed: pushed, pulled: pulled, failed: failed);
    } finally {
      _running = false;
    }
  }

  // ------------------------------------------------------------------ push

  Future<(int, int)> push(String uid) async {
    final queue = await db.select(db.syncQueue).get();
    queue.sort((a, b) {
      final o = _pushOrder
          .indexOf(a.entityTable)
          .compareTo(_pushOrder.indexOf(b.entityTable));
      return o != 0 ? o : a.id.compareTo(b.id);
    });
    var ok = 0, failed = 0;
    for (final item in queue) {
      try {
        final row = await _serialize(item.entityTable, item.rowId, uid);
        if (row != null) {
          await remote.upsert(item.entityTable, [
            row,
          ], onConflict: _conflictKeys[item.entityTable]!);
        }
        await (db.delete(
          db.syncQueue,
        )..where((t) => t.id.equals(item.id))).go();
        ok++;
      } catch (e) {
        failed++;
        await (db.update(
          db.syncQueue,
        )..where((t) => t.id.equals(item.id))).write(
          SyncQueueCompanion(
            attempts: Value(item.attempts + 1),
            lastError: Value(e.toString()),
          ),
        );
        debugPrint('sync push failed ${item.entityTable}/${item.rowId}: $e');
      }
    }
    return (ok, failed);
  }

  static String _ts(DateTime? d) => d!.toUtc().toIso8601String();
  static String? _tsN(DateTime? d) => d?.toUtc().toIso8601String();

  Future<Map<String, dynamic>?> _serialize(
    String table,
    String id,
    String uid,
  ) async {
    switch (table) {
      case SyncTables.profiles:
        final r = await (db.select(
          db.profiles,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'id': uid,
          'display_name': r.displayName,
          'age': r.age,
          'weight_kg': r.weightKg,
          'country': r.country,
          'time_zone': r.timeZone,
          'onboarding_completed': r.onboardingCompleted,
          'created_at': _ts(r.createdAt),
          'updated_at': _ts(r.updatedAt),
        };
      case SyncTables.hydrationSettings:
        final r = await (db.select(
          db.hydrationSettings,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'user_id': uid,
          'daily_target_ml': r.dailyTargetMl,
          'target_source': r.targetSource,
          'doctor_note': r.doctorNote,
          'reminder_amount_ml': r.reminderAmountMl,
          'updated_at': _ts(r.updatedAt),
        };
      case SyncTables.reminderSchedules:
        final r = await (db.select(
          db.reminderSchedules,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'user_id': uid,
          'enabled': r.enabled,
          'start_minute': r.startMinute,
          'end_minute': r.endMinute,
          'interval_minutes': r.intervalMinutes,
          'repeat_until_done': r.repeatUntilDone,
          'repeat_interval_minutes': r.repeatIntervalMinutes,
          'max_repeat_count': r.maxRepeatCount,
          'snooze_minutes': r.snoozeMinutes,
          'quiet_enabled': r.quietEnabled,
          'quiet_start_minute': r.quietStartMinute,
          'quiet_end_minute': r.quietEndMinute,
          'weekend_mode': r.weekendMode,
          'weekend_start_minute': r.weekendStartMinute,
          'weekend_end_minute': r.weekendEndMinute,
          'weekend_days': r.weekendDays,
          'updated_at': _ts(r.updatedAt),
        };
      case SyncTables.userPreferences:
        final r = await (db.select(
          db.userPreferences,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'user_id': uid,
          'theme_mode': r.themeMode,
          'locale_code': r.localeCode,
          'use_24h': r.use24h,
          'updated_at': _ts(r.updatedAt),
        };
      case SyncTables.containers:
        final r = await (db.select(
          db.containers,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'id': r.id,
          'user_id': uid,
          'name': r.name,
          'kind': r.kind,
          'volume_ml': r.volumeMl,
          'sort_order': r.sortOrder,
          'created_at': _ts(r.createdAt),
          'updated_at': _ts(r.updatedAt),
          'deleted_at': _tsN(r.deletedAt),
        };
      case SyncTables.waterLogs:
        final r = await (db.select(
          db.waterLogs,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'id': r.id,
          'user_id': uid,
          'amount_ml': r.amountMl,
          'logged_at': _ts(r.loggedAt),
          'local_date': r.localDate,
          'source': r.source,
          'container_id': r.containerId,
          'reminder_event_id': r.reminderEventId,
          'note': r.note,
          'created_at': _ts(r.createdAt),
          'updated_at': _ts(r.updatedAt),
          'deleted_at': _tsN(r.deletedAt),
        };
      case SyncTables.reminderEvents:
        final r = await (db.select(
          db.reminderEvents,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'user_id': uid,
          'local_date': r.localDate,
          'slot_minute': r.slotMinute,
          'scheduled_at': _ts(r.scheduledAt),
          'status': r.status,
          'acted_at': _tsN(r.actedAt),
          'snooze_count': r.snoozeCount,
          'snoozed_until': _tsN(r.snoozedUntil),
          'water_log_id': r.waterLogId,
          'amount_ml': r.amountMl,
          'created_at': _ts(r.createdAt),
          'updated_at': _ts(r.updatedAt),
        };
      case SyncTables.dailySummaries:
        final r = await (db.select(
          db.dailySummaries,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (r == null) return null;
        return {
          'user_id': uid,
          'local_date': r.localDate,
          'total_ml': r.totalMl,
          'target_ml': r.targetMl,
          'entry_count': r.entryCount,
          'reminders_done': r.remindersDone,
          'reminders_skipped': r.remindersSkipped,
          'reminders_missed': r.remindersMissed,
          'goal_met': r.goalMet,
          'created_at': _ts(r.createdAt),
          'updated_at': _ts(r.updatedAt),
        };
    }
    return null;
  }

  // ------------------------------------------------------------------ pull

  static DateTime _p(Object? v) => DateTime.parse(v as String).toUtc();
  static DateTime? _pN(Object? v) => v == null ? null : _p(v);

  /// Downloads changes and merges them. With [preferRemote] (first sign-in
  /// on a device), cloud settings win over local defaults.
  Future<int> pull(String uid, {bool preferRemote = false}) async {
    final p = await _profile();
    final prefs = await (db.select(
      db.userPreferences,
    )..where((t) => t.profileId.equals(p.id))).getSingle();
    final since = preferRemote ? null : prefs.lastPulledAt;
    final pullStarted = _clock.now().toUtc();
    var count = 0;
    final touchedDays = <String>{};

    bool newer(DateTime remoteTs, DateTime localTs) =>
        preferRemote || remoteTs.isAfter(localTs.toUtc());

    await db.transaction(() async {
      // profile
      for (final r in await remote.changedSince(
        SyncTables.profiles,
        uid,
        since,
      )) {
        if (!newer(_p(r['updated_at']), p.updatedAt)) continue;
        await (db.update(db.profiles)..where((t) => t.id.equals(p.id))).write(
          ProfilesCompanion(
            displayName: Value(r['display_name'] as String?),
            age: Value(r['age'] as int?),
            weightKg: Value((r['weight_kg'] as num?)?.toDouble()),
            country: Value(r['country'] as String?),
            timeZone: Value(r['time_zone'] as String?),
            onboardingCompleted: Value(
              (r['onboarding_completed'] as bool? ?? false) ||
                  p.onboardingCompleted,
            ),
            updatedAt: Value(_p(r['updated_at'])),
          ),
        );
        count++;
      }

      // hydration settings
      final hs = await (db.select(
        db.hydrationSettings,
      )..where((t) => t.profileId.equals(p.id))).getSingle();
      for (final r in await remote.changedSince(
        SyncTables.hydrationSettings,
        uid,
        since,
      )) {
        if (!newer(_p(r['updated_at']), hs.updatedAt)) continue;
        await (db.update(
          db.hydrationSettings,
        )..where((t) => t.id.equals(hs.id))).write(
          HydrationSettingsCompanion(
            dailyTargetMl: Value(r['daily_target_ml'] as int),
            targetSource: Value(r['target_source'] as String),
            doctorNote: Value(r['doctor_note'] as String?),
            reminderAmountMl: Value(r['reminder_amount_ml'] as int),
            updatedAt: Value(_p(r['updated_at'])),
          ),
        );
        count++;
      }

      // reminder schedule
      final rs = await (db.select(
        db.reminderSchedules,
      )..where((t) => t.profileId.equals(p.id))).getSingle();
      for (final r in await remote.changedSince(
        SyncTables.reminderSchedules,
        uid,
        since,
      )) {
        if (!newer(_p(r['updated_at']), rs.updatedAt)) continue;
        await (db.update(
          db.reminderSchedules,
        )..where((t) => t.id.equals(rs.id))).write(
          ReminderSchedulesCompanion(
            enabled: Value(r['enabled'] as bool),
            startMinute: Value(r['start_minute'] as int),
            endMinute: Value(r['end_minute'] as int),
            intervalMinutes: Value(r['interval_minutes'] as int),
            repeatUntilDone: Value(r['repeat_until_done'] as bool),
            repeatIntervalMinutes: Value(r['repeat_interval_minutes'] as int),
            maxRepeatCount: Value(r['max_repeat_count'] as int),
            snoozeMinutes: Value(r['snooze_minutes'] as int),
            quietEnabled: Value(r['quiet_enabled'] as bool),
            quietStartMinute: Value(r['quiet_start_minute'] as int),
            quietEndMinute: Value(r['quiet_end_minute'] as int),
            weekendMode: Value(r['weekend_mode'] as String),
            weekendStartMinute: Value(r['weekend_start_minute'] as int),
            weekendEndMinute: Value(r['weekend_end_minute'] as int),
            weekendDays: Value(r['weekend_days'] as String),
            updatedAt: Value(_p(r['updated_at'])),
          ),
        );
        count++;
      }

      // preferences
      for (final r in await remote.changedSince(
        SyncTables.userPreferences,
        uid,
        since,
      )) {
        if (!newer(_p(r['updated_at']), prefs.updatedAt)) continue;
        await (db.update(
          db.userPreferences,
        )..where((t) => t.id.equals(prefs.id))).write(
          UserPreferencesCompanion(
            themeMode: Value(r['theme_mode'] as String),
            localeCode: Value(r['locale_code'] as String),
            use24h: Value(r['use_24h'] as bool),
            updatedAt: Value(_p(r['updated_at'])),
          ),
        );
        count++;
      }

      // containers (by id)
      for (final r in await remote.changedSince(
        SyncTables.containers,
        uid,
        since,
      )) {
        final id = r['id'] as String;
        final local = await (db.select(
          db.containers,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (local != null && !newer(_p(r['updated_at']), local.updatedAt)) {
          continue;
        }
        await db
            .into(db.containers)
            .insertOnConflictUpdate(
              ContainersCompanion(
                id: Value(id),
                profileId: Value(p.id),
                name: Value(r['name'] as String),
                kind: Value(r['kind'] as String),
                volumeMl: Value(r['volume_ml'] as int),
                sortOrder: Value(r['sort_order'] as int),
                createdAt: Value(_p(r['created_at'])),
                updatedAt: Value(_p(r['updated_at'])),
                deletedAt: Value(_pN(r['deleted_at'])),
              ),
            );
        count++;
      }

      // water logs (by id)
      for (final r in await remote.changedSince(
        SyncTables.waterLogs,
        uid,
        since,
      )) {
        final id = r['id'] as String;
        final local = await (db.select(
          db.waterLogs,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (local != null && !newer(_p(r['updated_at']), local.updatedAt)) {
          continue;
        }
        final day = r['local_date'] as String;
        await db
            .into(db.waterLogs)
            .insertOnConflictUpdate(
              WaterLogsCompanion(
                id: Value(id),
                profileId: Value(p.id),
                amountMl: Value(r['amount_ml'] as int),
                loggedAt: Value(_p(r['logged_at'])),
                localDate: Value(day),
                source: Value(r['source'] as String),
                containerId: Value(r['container_id'] as String?),
                reminderEventId: Value(r['reminder_event_id'] as String?),
                note: Value(r['note'] as String?),
                createdAt: Value(_p(r['created_at'])),
                updatedAt: Value(_p(r['updated_at'])),
                deletedAt: Value(_pN(r['deleted_at'])),
              ),
            );
        touchedDays.add(day);
        if (local != null) touchedDays.add(local.localDate);
        count++;
      }

      // reminder events (by day + slot)
      for (final r in await remote.changedSince(
        SyncTables.reminderEvents,
        uid,
        since,
      )) {
        final day = r['local_date'] as String;
        final slot = r['slot_minute'] as int;
        final id = Ids.reminderEvent(p.id, day, slot);
        final local = await (db.select(
          db.reminderEvents,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (local != null && !newer(_p(r['updated_at']), local.updatedAt)) {
          continue;
        }
        await db
            .into(db.reminderEvents)
            .insertOnConflictUpdate(
              ReminderEventsCompanion(
                id: Value(id),
                profileId: Value(p.id),
                localDate: Value(day),
                slotMinute: Value(slot),
                scheduledAt: Value(_p(r['scheduled_at'])),
                status: Value(r['status'] as String),
                actedAt: Value(_pN(r['acted_at'])),
                snoozeCount: Value(r['snooze_count'] as int),
                snoozedUntil: Value(_pN(r['snoozed_until'])?.toLocal()),
                waterLogId: Value(r['water_log_id'] as String?),
                amountMl: Value(r['amount_ml'] as int?),
                createdAt: Value(_p(r['created_at'])),
                updatedAt: Value(_p(r['updated_at'])),
              ),
            );
        touchedDays.add(day);
        count++;
      }

      // daily summaries: take the historical target, totals are recomputed.
      for (final r in await remote.changedSince(
        SyncTables.dailySummaries,
        uid,
        since,
      )) {
        final day = r['local_date'] as String;
        final id = Ids.dailySummary(p.id, day);
        final local = await (db.select(
          db.dailySummaries,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (local != null && !newer(_p(r['updated_at']), local.updatedAt)) {
          continue;
        }
        await db
            .into(db.dailySummaries)
            .insertOnConflictUpdate(
              DailySummariesCompanion(
                id: Value(id),
                profileId: Value(p.id),
                localDate: Value(day),
                targetMl: Value(r['target_ml'] as int),
                createdAt: Value(_p(r['created_at'])),
                updatedAt: Value(_p(r['updated_at'])),
              ),
            );
        touchedDays.add(day);
        count++;
      }

      for (final day in touchedDays) {
        await _summaries.recompute(p.id, day);
      }
      await (db.update(db.userPreferences)..where((t) => t.id.equals(prefs.id)))
          .write(UserPreferencesCompanion(lastPulledAt: Value(pullStarted)));
    });
    return count;
  }
}
