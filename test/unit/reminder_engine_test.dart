import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydratrack/notifications/notification_dispatcher.dart';
import 'package:hydratrack/services/reminder/notification_gateway.dart';
import 'package:hydratrack/core/time/clock.dart';
import 'package:hydratrack/core/utils/date_utils.dart';
import 'package:hydratrack/database/app_database.dart';
import 'package:hydratrack/features/profile/data/profile_repository.dart';
import 'package:hydratrack/features/water_log/data/water_log_repository.dart';
import 'package:hydratrack/services/reminder/reminder_engine.dart';
import 'package:hydratrack/services/reminder/reminder_models.dart';

import '../helpers/fakes.dart';

void main() {
  late AppDatabase db;
  late FixedClock clock;
  late FakeGateway gw;
  late ReminderEngine engine;
  late ProfileRepository profiles;
  late WaterLogRepository logs;
  const day = '2026-12-03'; // Thursday

  Future<void> configure() async {
    await profiles.saveSchedule(
      const ReminderSchedulesCompanion(
        startMinute: Value(8 * 60),
        endMinute: Value(11 * 60),
        intervalMinutes: Value(60),
        repeatUntilDone: Value(true),
        repeatIntervalMinutes: Value(10),
        maxRepeatCount: Value(3),
        snoozeMinutes: Value(15),
      ),
    );
  }

  Future<ReminderEventRow?> ev(int slot) async {
    final pid = await profiles.requireProfileId();
    return engine.event(pid, day, slot);
  }

  String hm(DateTime t) => MinuteOfDay.format(MinuteOfDay.of(t));
  List<String> scheduledTimes() =>
      gw.sortedScheduled.map((n) => hm(n.fireAt)).toList();

  setUp(() async {
    db = memoryDb();
    clock = FixedClock(DateTime(2026, 12, 3, 7, 0));
    gw = FakeGateway();
    profiles = ProfileRepository(db, clock: clock);
    logs = WaterLogRepository(db, clock: clock);
    engine = ReminderEngine(db: db, gateway: gw, clock: clock);
    await profiles.ensureProfile();
    await configure();
  });

  tearDown(() => db.close());

  test('sync schedules the plan and is idempotent (no duplicates)', () async {
    await engine.sync();
    expect(scheduledTimes().take(5).toList(), [
      '08:00',
      '08:10',
      '08:20',
      '08:30',
      '09:00',
    ]);
    final calls = gw.scheduleCalls;
    await engine.sync();
    await engine.sync();
    expect(gw.scheduleCalls, calls, reason: 'resync must not reschedule');
    expect(gw.scheduled.length, gw.scheduled.keys.toSet().length);
  });

  test('dismissing a notification does NOT complete it; it repeats', () async {
    await engine.sync();
    clock.current = DateTime(2026, 12, 3, 8, 0);
    final fired = gw.fireDue(clock.now());
    expect(fired.single.n.slotMinute, 480);
    gw.dismiss(fired.single.n.id); // user swipes it away

    clock.current = DateTime(2026, 12, 3, 8, 5);
    await engine.sync(); // e.g. app opened
    expect((await ev(480))!.status, 'pending');
    expect(await logs.totalFor(day), 0, reason: 'no water added on dismiss');

    clock.current = DateTime(2026, 12, 3, 8, 10);
    final repeat = gw.fireDue(clock.now());
    expect(repeat.single.n.kind, PlannedKind.repeat);
    expect(repeat.single.n.slotMinute, 480);
  });

  test(
    'DONE logs water, closes reminder, cancels repeats, keeps next slot',
    () async {
      await engine.sync();
      clock.current = DateTime(2026, 12, 3, 8, 11);
      gw.fireDue(clock.now());
      expect(gw.tray.length, 2);

      final r = await engine.markDone(day, 480, amountMl: 300);
      expect(r, ActionOutcome.applied);

      final e = (await ev(480))!;
      expect(e.status, 'done');
      expect(e.amountMl, 300);
      expect(await logs.totalFor(day), 300);
      expect(
        scheduledTimes().first,
        '09:00',
        reason: 'repeats 08:20/08:30 gone',
      );
      expect(gw.tray, isEmpty, reason: 'delivered alerts cleared');

      // Second tap (e.g. notification action AND in-app button) is ignored.
      expect(await engine.markDone(day, 480), ActionOutcome.alreadyHandled);
      expect(await logs.totalFor(day), 300);
      final summary = await logs.summaries.recompute(
        await profiles.requireProfileId(),
        day,
      );
      expect(summary.remindersDone, 1);
    },
  );

  test('DONE without amount uses the configured reminder amount', () async {
    await profiles.setReminderAmount(200);
    clock.current = DateTime(2026, 12, 3, 8, 1);
    await engine.markDone(day, 480);
    expect(await logs.totalFor(day), 200);
  });

  test('concurrent DONE from two isolates logs water exactly once', () async {
    final other = ReminderEngine(db: db, gateway: gw, clock: clock);
    clock.current = DateTime(2026, 12, 3, 8, 1);
    final results = await Future.wait([
      engine.markDone(day, 480),
      other.markDone(day, 480),
    ]);
    expect(results.where((r) => r == ActionOutcome.applied).length, 1);
    final rows = await (db.select(db.waterLogs)).get();
    expect(rows.length, 1);
  });

  test(
    'SNOOZE keeps it pending, adds no water, re-alerts after snooze',
    () async {
      await engine.sync();
      clock.current = DateTime(2026, 12, 3, 8, 2);
      gw.fireDue(clock.now());
      expect(await engine.snooze(day, 480), ActionOutcome.applied);

      final e = (await ev(480))!;
      expect(e.status, 'snoozed');
      expect(e.snoozeCount, 1);
      expect(await logs.totalFor(day), 0);
      final slot1 = gw.sortedScheduled
          .where((n) => n.day == day && n.slotMinute == 480)
          .toList();
      expect(slot1.map((n) => hm(n.fireAt)).toList(), [
        '08:17',
        '08:27',
        '08:37',
        '08:47',
      ]);
      expect(slot1.first.kind, PlannedKind.snooze);

      // Snooze can be repeated; still no water.
      clock.current = DateTime(2026, 12, 3, 8, 18);
      await engine.snooze(day, 480, minutes: 5);
      expect((await ev(480))!.snoozeCount, 2);
      expect(gw.sortedScheduled.first.fireAt, DateTime(2026, 12, 3, 8, 23));
    },
  );

  test(
    'no Skip: an old Skip button does nothing, reminder stays open',
    () async {
      await engine.sync();
      clock.current = DateTime(2026, 12, 3, 8, 1);
      final payload = gw.scheduled[gw.sortedScheduled.first.id]!.payload;
      // A notification shown by an older version could still carry Skip.
      final handled = await applyNotificationAction(
        engine,
        NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotificationAction,
          actionId: 'hydra_skip',
          payload: payload.encode(),
        ),
      );
      expect(handled, isFalse);
      expect((await ev(480))?.status ?? 'pending', 'pending');
      expect(await logs.totalFor(day), 0);
      // Repeats for the open reminder are still scheduled.
      expect(
        gw.sortedScheduled.where((n) => n.slotMinute == 480).length,
        greaterThan(1),
      );
    },
  );

  test('alerts from an older notification style are re-created', () async {
    await engine.sync();
    final first = gw.scheduled[gw.sortedScheduled.first.id]!;
    // Simulate an alert scheduled by the previous version (old fingerprint).
    gw.scheduled[first.n.id] = ScheduledFake(
      first.n,
      first.content,
      ReminderPayload(
        day: first.payload.day,
        slotMinute: first.payload.slotMinute,
        sequence: first.payload.sequence,
        fingerprint: 'old-style',
      ),
    );
    final calls = gw.scheduleCalls;
    await engine.sync();
    expect(gw.scheduleCalls, calls + 1, reason: 'only the stale one');
    expect(
      gw.scheduled[first.n.id]!.payload.fingerprint,
      startsWith(NotificationContent.styleVersion),
    );
  });

  test('switching to the ringer service re-creates every alert once', () async {
    await engine.sync();
    final count = gw.scheduled.length;
    final before = gw.scheduleCalls;
    gw.alertStyle = 'ring';
    await engine.sync();
    expect(gw.scheduleCalls - before, count);
    final again = gw.scheduleCalls;
    await engine.sync();
    expect(gw.scheduleCalls, again, reason: 'idempotent');
  });

  test('a new alarm tone re-creates every alert with that tone', () async {
    await engine.sync();
    final count = gw.scheduled.length;
    expect(
      gw.scheduled.values.every((s) => s.content.soundUri == null),
      isTrue,
    );
    final before = gw.scheduleCalls;
    await profiles.setAlarmSound('content://media/internal/audio/7', 'Bells');
    await engine.sync();
    expect(gw.scheduleCalls - before, count, reason: 'all re-created once');
    expect(
      gw.scheduled.values.every(
        (s) => s.content.soundUri == 'content://media/internal/audio/7',
      ),
      isTrue,
    );
    final again = gw.scheduleCalls;
    await engine.sync();
    expect(gw.scheduleCalls, again, reason: 'idempotent');
    final p = await profiles.preferences();
    expect(p.alarmSoundName, 'Bells');
    await profiles.setAlarmSound(null, 'ignored');
    expect((await profiles.preferences()).alarmSoundName, isNull);
  });

  test(
    'no response: repeats run out and the next slot marks it missed',
    () async {
      await engine.sync();
      clock.current = DateTime(2026, 12, 3, 8, 59);
      final fired = gw.fireDue(clock.now());
      expect(
        fired.where((f) => f.n.slotMinute == 480).length,
        4,
        reason: 'initial + 3 repeats, never more',
      );
      await engine.sync();
      expect((await ev(480))!.status, 'pending');
      expect(gw.tray.length, 1, reason: 'only newest alert kept in tray');

      clock.current = DateTime(2026, 12, 3, 9, 0);
      await engine.sync();
      expect((await ev(480))!.status, 'missed');
      expect((await ev(540))!.status, 'pending');
      expect(await logs.totalFor(day), 0, reason: 'missed water is not forced');
    },
  );

  test('reaching the target stops today\'s reminders', () async {
    await engine.sync();
    clock.current = DateTime(2026, 12, 3, 8, 30);
    await engine.sync();
    await logs.add(amountMl: 1000, source: 'quick');
    await logs.add(amountMl: 1000, source: 'custom', allowDuplicate: true);
    await engine.sync();
    expect(gw.sortedScheduled.where((n) => n.day == day), isEmpty);
    expect(gw.sortedScheduled.any((n) => n.day == '2026-12-04'), isTrue);
    expect((await ev(480))!.status, 'goal_reached');
  });

  test(
    'midnight: new day starts at zero, history preserved, old open → missed',
    () async {
      clock.current = DateTime(2026, 12, 3, 10, 5);
      await engine.sync();
      await logs.add(amountMl: 500);
      clock.current = DateTime(2026, 12, 4, 0, 1);
      await engine.sync();
      expect(await logs.totalFor('2026-12-04'), 0);
      expect(await logs.totalFor(day), 500);
      expect((await ev(600))!.status, 'missed');
    },
  );

  test(
    'history back-fill creates events for slots that passed while closed',
    () async {
      clock.current = DateTime(2026, 12, 3, 7, 0);
      await engine.sync();
      clock.current = DateTime(2026, 12, 3, 12, 0); // app was not opened
      await engine.sync();
      final rows = await (db.select(
        db.reminderEvents,
      )..where((t) => t.localDate.equals(day))).get();
      expect(rows.map((r) => r.slotMinute).toSet(), {480, 540, 600, 660});
      expect(rows.every((r) => r.status == 'missed'), isTrue);
    },
  );

  test('time-zone change reschedules everything', () async {
    await engine.sync();
    final before = gw.scheduleCalls;
    gw.tz = 'Europe/London';
    await engine.sync();
    expect(gw.scheduleCalls - before, gw.scheduled.length);
  });

  test('disabling reminders cancels all pending alerts', () async {
    await engine.sync();
    expect(gw.scheduled, isNotEmpty);
    await profiles.saveSchedule(
      const ReminderSchedulesCompanion(enabled: Value(false)),
    );
    await engine.sync();
    expect(gw.scheduled, isEmpty);
  });
}
