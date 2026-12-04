import '../../core/utils/date_utils.dart';

enum WeekendMode { same, custom, off }

/// Immutable reminder configuration (mirrors `reminder_schedules`).
class ReminderConfig {
  const ReminderConfig({
    this.enabled = true,
    this.startMinute = 8 * 60,
    this.endMinute = 22 * 60,
    this.intervalMinutes = 60,
    this.repeatUntilDone = true,
    this.repeatIntervalMinutes = 10,
    this.maxRepeatCount = 3,
    this.snoozeMinutes = 10,
    this.quietEnabled = false,
    this.quietStartMinute = 13 * 60,
    this.quietEndMinute = 14 * 60,
    this.weekendMode = WeekendMode.same,
    this.weekendStartMinute = 9 * 60,
    this.weekendEndMinute = 22 * 60,
    this.weekendDays = const {6, 7},
  });

  final bool enabled;
  final int startMinute;
  final int endMinute;
  final int intervalMinutes;
  final bool repeatUntilDone;
  final int repeatIntervalMinutes;
  final int maxRepeatCount;
  final int snoozeMinutes;
  final bool quietEnabled;
  final int quietStartMinute;
  final int quietEndMinute;
  final WeekendMode weekendMode;
  final int weekendStartMinute;
  final int weekendEndMinute;
  final Set<int> weekendDays;

  ReminderConfig copyWith({
    bool? enabled,
    int? startMinute,
    int? endMinute,
    int? intervalMinutes,
    bool? repeatUntilDone,
    int? repeatIntervalMinutes,
    int? maxRepeatCount,
    int? snoozeMinutes,
    bool? quietEnabled,
    int? quietStartMinute,
    int? quietEndMinute,
    WeekendMode? weekendMode,
    int? weekendStartMinute,
    int? weekendEndMinute,
    Set<int>? weekendDays,
  }) => ReminderConfig(
    enabled: enabled ?? this.enabled,
    startMinute: startMinute ?? this.startMinute,
    endMinute: endMinute ?? this.endMinute,
    intervalMinutes: intervalMinutes ?? this.intervalMinutes,
    repeatUntilDone: repeatUntilDone ?? this.repeatUntilDone,
    repeatIntervalMinutes: repeatIntervalMinutes ?? this.repeatIntervalMinutes,
    maxRepeatCount: maxRepeatCount ?? this.maxRepeatCount,
    snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
    quietEnabled: quietEnabled ?? this.quietEnabled,
    quietStartMinute: quietStartMinute ?? this.quietStartMinute,
    quietEndMinute: quietEndMinute ?? this.quietEndMinute,
    weekendMode: weekendMode ?? this.weekendMode,
    weekendStartMinute: weekendStartMinute ?? this.weekendStartMinute,
    weekendEndMinute: weekendEndMinute ?? this.weekendEndMinute,
    weekendDays: weekendDays ?? this.weekendDays,
  );

  /// Hard cap so a single slot can never fan out into a flood of alerts.
  static const maxRepeatsCap = 10;

  int get effectiveRepeats =>
      repeatUntilDone ? maxRepeatCount.clamp(0, maxRepeatsCap) : 0;

  /// Active window for [day] or null if there are no reminders that day.
  ({int start, int end})? windowFor(String day) {
    final weekday = DayKey.parse(day).weekday;
    final isWeekend = weekendDays.contains(weekday);
    if (isWeekend && weekendMode == WeekendMode.off) return null;
    if (isWeekend && weekendMode == WeekendMode.custom) {
      return (start: weekendStartMinute, end: weekendEndMinute);
    }
    return (start: startMinute, end: endMinute);
  }

  bool isQuiet(int minute) =>
      quietEnabled &&
      MinuteOfDay.inRange(minute, quietStartMinute, quietEndMinute);

  /// Slot minutes for [day]: start, start+interval, … ≤ end, minus quiet
  /// hours.
  List<int> slotsFor(String day) {
    final w = windowFor(day);
    if (w == null || intervalMinutes < 5 || w.end <= w.start) return const [];
    final out = <int>[];
    for (var m = w.start; m <= w.end && m < 24 * 60; m += intervalMinutes) {
      if (!isQuiet(m)) out.add(m);
    }
    return out;
  }

  String? validate() {
    if (endMinute <= startMinute) return 'end_before_start';
    if (weekendMode == WeekendMode.custom &&
        weekendEndMinute <= weekendStartMinute) {
      return 'weekend_end_before_start';
    }
    if (intervalMinutes < 15 || intervalMinutes > 360) return 'interval';
    if (repeatIntervalMinutes < 5 || repeatIntervalMinutes > 120) {
      return 'repeat_interval';
    }
    if (snoozeMinutes < 5 || snoozeMinutes > 120) return 'snooze';
    return null;
  }
}

enum ReminderStatus {
  pending('pending'),
  snoozed('snoozed'),
  done('done'),
  skipped('skipped'),
  missed('missed'),
  goalReached('goal_reached');

  const ReminderStatus(this.code);
  final String code;

  static ReminderStatus parse(String code) =>
      values.firstWhere((s) => s.code == code, orElse: () => pending);

  /// Still waiting for the user (Repeat Until Done keeps alerting).
  bool get isOpen => this == pending || this == snoozed;
}

/// Minimal view of a reminder event that the planner needs.
class EventState {
  const EventState({
    required this.day,
    required this.slotMinute,
    required this.status,
    this.snoozedUntil,
  });
  final String day;
  final int slotMinute;
  final ReminderStatus status;
  final DateTime? snoozedUntil;
}

enum PlannedKind { initial, repeat, snooze, snoozeRepeat }

/// One OS notification the device should have scheduled.
class PlannedNotification {
  const PlannedNotification({
    required this.id,
    required this.fireAt,
    required this.day,
    required this.slotMinute,
    required this.kind,
    required this.sequence,
  });

  final int id;
  final DateTime fireAt;
  final String day;
  final int slotMinute;
  final PlannedKind kind;

  /// 0 = first alert, 1.. = repeats (snoozes use 16..31).
  final int sequence;

  String get eventKey => '$day|$slotMinute';

  @override
  String toString() =>
      'Planned($id ${kind.name}#$sequence $eventKey @ $fireAt)';
}

/// Deterministic notification ids. Every alert of a given reminder slot lives
/// in its own block of 32 ids, so the scheduler can always find and cancel
/// all of them, and re-planning reproduces exactly the same ids (no
/// duplicates).
class NotificationIds {
  NotificationIds._();
  static const perSlot = 32;
  static const snoozeBase = 16;

  static int base(String day, int slotMinute) =>
      ((DayKey.epochDay(day) % 1000) * 1440 + slotMinute) * perSlot;

  static int of(String day, int slotMinute, int sequence) =>
      base(day, slotMinute) + sequence;

  static Iterable<int> allFor(String day, int slotMinute) sync* {
    final b = base(day, slotMinute);
    for (var i = 0; i < perSlot; i++) {
      yield b + i;
    }
  }
}
