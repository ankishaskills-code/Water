import 'package:flutter_test/flutter_test.dart';
import 'package:hydratrack/core/utils/date_utils.dart';
import 'package:hydratrack/services/reminder/reminder_models.dart';
import 'package:hydratrack/services/reminder/reminder_planner.dart';

void main() {
  const planner = ReminderPlanner();
  // 2026-12-03 is a Thursday.
  final thu = DateTime(2026, 12, 3, 7, 0);
  const day = '2026-12-03';

  List<PlannedNotification> plan(
    ReminderConfig c, {
    DateTime? now,
    int total = 0,
    int target = 2000,
    List<EventState> events = const [],
    int horizon = 1,
    int budget = 500,
  }) => planner.plan(
    config: c,
    now: now ?? thu,
    todayTotalMl: total,
    todayTargetMl: target,
    events: events,
    horizonDays: horizon,
    maxNotifications: budget,
  );

  String hm(DateTime t) => MinuteOfDay.format(MinuteOfDay.of(t));

  test('slots respect start, end and interval', () {
    const c = ReminderConfig(
      startMinute: 8 * 60,
      endMinute: 12 * 60,
      intervalMinutes: 60,
    );
    expect(c.slotsFor(day), [480, 540, 600, 660, 720]);
  });

  test(
    'repeat until done: each slot gets initial + repeats before next slot',
    () {
      const c = ReminderConfig(
        startMinute: 8 * 60,
        endMinute: 10 * 60,
        intervalMinutes: 60,
        repeatIntervalMinutes: 15,
        maxRepeatCount: 3,
      );
      final p = plan(c);
      expect(p.map((n) => hm(n.fireAt)).toList(), [
        '08:00', '08:15', '08:30', '08:45', // slot 1 + 3 repeats
        '09:00', '09:15', '09:30', '09:45', // slot 2 + 3 repeats
        '10:00', // last slot: window ends, no repeats after end
      ]);
      expect(p.first.kind, PlannedKind.initial);
      expect(p[1].kind, PlannedKind.repeat);
    },
  );

  test('repeats never overlap the next slot (no stacked duplicates)', () {
    const c = ReminderConfig(
      startMinute: 8 * 60,
      endMinute: 9 * 60,
      intervalMinutes: 30,
      repeatIntervalMinutes: 20,
      maxRepeatCount: 5,
    );
    final p = plan(c);
    expect(p.map((n) => hm(n.fireAt)).toList(), [
      '08:00',
      '08:20',
      '08:30',
      '08:50',
      '09:00',
    ]);
  });

  test('repeat disabled → single alert per slot', () {
    const c = ReminderConfig(
      startMinute: 8 * 60,
      endMinute: 10 * 60,
      intervalMinutes: 60,
      repeatUntilDone: false,
    );
    expect(plan(c).length, 3);
  });

  test('done / skipped / missed slots get no alerts; pending keep repeats', () {
    const c = ReminderConfig(
      startMinute: 8 * 60,
      endMinute: 10 * 60,
      intervalMinutes: 60,
      repeatIntervalMinutes: 15,
      maxRepeatCount: 2,
    );
    final now = DateTime(2026, 12, 3, 8, 5);
    final p = plan(
      c,
      now: now,
      events: [
        const EventState(
          day: day,
          slotMinute: 540,
          status: ReminderStatus.done,
        ),
        const EventState(
          day: day,
          slotMinute: 600,
          status: ReminderStatus.skipped,
        ),
      ],
    );
    // 08:00 slot is pending (dismissed, unanswered) → repeats continue.
    expect(p.map((n) => hm(n.fireAt)).toList(), ['08:15', '08:30']);
  });

  test('snoozed slot alerts at snoozedUntil then repeats', () {
    const c = ReminderConfig(
      startMinute: 8 * 60,
      endMinute: 10 * 60,
      intervalMinutes: 60,
      repeatIntervalMinutes: 10,
      maxRepeatCount: 2,
    );
    final now = DateTime(2026, 12, 3, 8, 2);
    final p = plan(
      c,
      now: now,
      events: [
        EventState(
          day: day,
          slotMinute: 480,
          status: ReminderStatus.snoozed,
          snoozedUntil: DateTime(2026, 12, 3, 8, 12),
        ),
      ],
    );
    final slot1 = p.where((n) => n.slotMinute == 480).toList();
    expect(slot1.map((n) => hm(n.fireAt)).toList(), [
      '08:12',
      '08:22',
      '08:32',
    ]);
    expect(slot1.first.kind, PlannedKind.snooze);
    expect(slot1.first.sequence, NotificationIds.snoozeBase);
  });

  test('a snooze past the next slot still fires once, without repeats', () {
    const c = ReminderConfig(
      startMinute: 8 * 60,
      endMinute: 10 * 60,
      intervalMinutes: 60,
    );
    final p = plan(
      c,
      now: DateTime(2026, 12, 3, 8, 55),
      events: [
        EventState(
          day: day,
          slotMinute: 480,
          status: ReminderStatus.snoozed,
          snoozedUntil: DateTime(2026, 12, 3, 9, 5),
        ),
      ],
    );
    final s = p.where((n) => n.slotMinute == 480).toList();
    expect(s.map((n) => hm(n.fireAt)).toList(), ['09:05']);
  });

  test('quiet hours suppress slots and repeats', () {
    const c = ReminderConfig(
      startMinute: 12 * 60,
      endMinute: 15 * 60,
      intervalMinutes: 60,
      repeatIntervalMinutes: 20,
      maxRepeatCount: 2,
      quietEnabled: true,
      quietStartMinute: 12 * 60 + 30,
      quietEndMinute: 14 * 60,
    );
    final p = plan(c, now: DateTime(2026, 12, 3, 11));
    final times = p.map((n) => hm(n.fireAt)).toList();
    expect(
      times,
      ['12:20', '14:00', '14:20', '14:40', '15:00'].toList()
        ..insert(0, '12:00'),
    );
    for (final t in p) {
      expect(c.isQuiet(MinuteOfDay.of(t.fireAt)), isFalse);
    }
  });

  test('quiet hours crossing midnight', () {
    expect(MinuteOfDay.inRange(23 * 60, 22 * 60, 6 * 60), isTrue);
    expect(MinuteOfDay.inRange(5 * 60, 22 * 60, 6 * 60), isTrue);
    expect(MinuteOfDay.inRange(12 * 60, 22 * 60, 6 * 60), isFalse);
  });

  test(
    'daily target reached → no more alerts today, tomorrow still planned',
    () {
      const c = ReminderConfig(
        startMinute: 8 * 60,
        endMinute: 10 * 60,
        intervalMinutes: 60,
      );
      final p = plan(c, total: 2000, target: 2000, horizon: 2);
      expect(p.every((n) => n.day == '2026-12-04'), isTrue);
      expect(p, isNotEmpty);
    },
  );

  test('disabled reminders → nothing', () {
    expect(plan(const ReminderConfig(enabled: false)), isEmpty);
  });

  test('weekend modes', () {
    // 2026-12-05 is a Saturday.
    final sat = DateTime(2026, 12, 5, 6);
    const off = ReminderConfig(weekendMode: WeekendMode.off);
    expect(
      planner.plan(
        config: off,
        now: sat,
        todayTotalMl: 0,
        todayTargetMl: 2000,
        events: const [],
        horizonDays: 1,
      ),
      isEmpty,
    );
    const custom = ReminderConfig(
      weekendMode: WeekendMode.custom,
      weekendStartMinute: 10 * 60,
      weekendEndMinute: 12 * 60,
      intervalMinutes: 60,
      repeatUntilDone: false,
    );
    final p = planner.plan(
      config: custom,
      now: sat,
      todayTotalMl: 0,
      todayTargetMl: 2000,
      events: const [],
      horizonDays: 1,
    );
    expect(p.map((n) => hm(n.fireAt)).toList(), ['10:00', '11:00', '12:00']);
  });

  test('budget caps to the earliest notifications (iOS 64 limit)', () {
    const c = ReminderConfig(
      startMinute: 6 * 60,
      endMinute: 23 * 60,
      intervalMinutes: 30,
      repeatIntervalMinutes: 5,
      maxRepeatCount: 5,
    );
    final p = plan(c, horizon: 2, budget: 60);
    expect(p.length, 60);
    for (var i = 1; i < p.length; i++) {
      expect(p[i].fireAt.isBefore(p[i - 1].fireAt), isFalse);
    }
  });

  test('notification ids are unique and deterministic', () {
    const c = ReminderConfig(
      startMinute: 6 * 60,
      endMinute: 23 * 60,
      intervalMinutes: 30,
      repeatIntervalMinutes: 5,
      maxRepeatCount: 5,
    );
    final a = plan(c, horizon: 3);
    final b = plan(c, horizon: 3);
    expect(a.map((n) => n.id).toSet().length, a.length);
    expect(a.map((n) => n.id).toList(), b.map((n) => n.id).toList());
  });

  test('nothing scheduled in the past; plan from mid-day', () {
    const c = ReminderConfig(
      startMinute: 8 * 60,
      endMinute: 12 * 60,
      intervalMinutes: 60,
      repeatUntilDone: false,
    );
    final p = plan(c, now: DateTime(2026, 12, 3, 10, 30));
    expect(p.map((n) => hm(n.fireAt)).toList(), ['11:00', '12:00']);
  });

  test('validation', () {
    expect(
      const ReminderConfig(startMinute: 600, endMinute: 500).validate(),
      'end_before_start',
    );
    expect(const ReminderConfig().validate(), isNull);
  });
}
