import '../../core/utils/date_utils.dart';
import 'reminder_models.dart';

/// Pure function at the heart of "Reminder Until Done".
///
/// Given the configuration, the current time, today's progress and the known
/// reminder events, it returns the exact list of notifications that should be
/// pending on the device. The scheduler then diffs this against the OS, so
/// running the planner any number of times never produces duplicates.
///
/// Rules implemented here:
/// * A slot whose event is DONE, SKIPPED, MISSED or GOAL_REACHED gets no
///   alerts. Merely dismissing a notification changes nothing, so an
///   unanswered slot keeps its repeats (repeat-until-done).
/// * Repeats fire every `repeatIntervalMinutes`, at most `maxRepeatCount`
///   times, and never at or after the next slot (the next slot supersedes the
///   unanswered one, which prevents stacking duplicate alerts).
/// * A SNOOZED slot alerts again at `snoozedUntil`, followed by repeats.
/// * Nothing is scheduled inside quiet hours or outside the active window.
/// * Once today's target is reached, today's remaining alerts are dropped;
///   tomorrow's are still planned.
/// * [maxNotifications] caps the result (iOS keeps only 64 pending
///   notifications), earliest first — a rolling window that is topped up
///   every time the app or a notification action runs.
class ReminderPlanner {
  const ReminderPlanner();

  List<PlannedNotification> plan({
    required ReminderConfig config,
    required DateTime now,
    required int todayTotalMl,
    required int todayTargetMl,
    required Iterable<EventState> events,
    int horizonDays = 2,
    int maxNotifications = 60,
  }) {
    if (!config.enabled) return const [];
    final byKey = {for (final e in events) '${e.day}|${e.slotMinute}': e};
    final today = DayKey.of(now);
    final goalMetToday = todayTargetMl > 0 && todayTotalMl >= todayTargetMl;
    final out = <PlannedNotification>[];

    for (var offset = 0; offset < horizonDays; offset++) {
      final day = DayKey.addDays(today, offset);
      if (offset == 0 && goalMetToday) continue;
      final window = config.windowFor(day);
      if (window == null) continue;
      final windowEnd = MinuteOfDay.at(day, window.end);
      final slots = config.slotsFor(day);

      for (var i = 0; i < slots.length; i++) {
        final slot = slots[i];
        final slotTime = MinuteOfDay.at(day, slot);
        // Alerts for this slot must stop when the next slot begins.
        final cutoff = i + 1 < slots.length
            ? MinuteOfDay.at(day, slots[i + 1])
            : windowEnd.add(const Duration(minutes: 1));

        final event = byKey['$day|$slot'];
        final status = event?.status ?? ReminderStatus.pending;
        if (!status.isOpen) continue;

        final DateTime base;
        final bool snoozed;
        if (status == ReminderStatus.snoozed && event?.snoozedUntil != null) {
          base = event!.snoozedUntil!;
          snoozed = true;
        } else {
          base = slotTime;
          snoozed = false;
        }

        final repeats = config.effectiveRepeats;
        for (var k = 0; k <= repeats; k++) {
          final fireAt = base.add(
            Duration(minutes: k * config.repeatIntervalMinutes),
          );
          if (!fireAt.isAfter(now)) continue; // already fired / in the past
          // The next slot supersedes an unanswered one — except the snooze
          // alert itself, which the user explicitly asked for.
          if (!fireAt.isBefore(cutoff) && !(snoozed && k == 0)) break;
          if (fireAt.isAfter(windowEnd)) break; // outside active window
          if (DayKey.of(fireAt) != day) break; // never spill past midnight
          if (config.isQuiet(MinuteOfDay.of(fireAt))) continue;
          final seq = (snoozed ? NotificationIds.snoozeBase : 0) + k;
          out.add(
            PlannedNotification(
              id: NotificationIds.of(day, slot, seq),
              fireAt: fireAt,
              day: day,
              slotMinute: slot,
              kind: snoozed
                  ? (k == 0 ? PlannedKind.snooze : PlannedKind.snoozeRepeat)
                  : (k == 0 ? PlannedKind.initial : PlannedKind.repeat),
              sequence: seq,
            ),
          );
        }
      }
    }

    out.sort((a, b) => a.fireAt.compareTo(b.fireAt));
    return out.length > maxNotifications
        ? out.sublist(0, maxNotifications)
        : out;
  }

  /// The next alert time, for the dashboard.
  DateTime? nextFire(List<PlannedNotification> plan) =>
      plan.isEmpty ? null : plan.first.fireAt;
}
