import 'package:flutter_test/flutter_test.dart';
import 'package:hydratrack/core/time/clock.dart';
import 'package:hydratrack/core/utils/date_utils.dart';
import 'package:hydratrack/database/app_database.dart';
import 'package:hydratrack/features/analytics/data/analytics_service.dart';
import 'package:hydratrack/features/containers/data/container_repository.dart';
import 'package:hydratrack/features/profile/data/profile_repository.dart';
import 'package:hydratrack/features/water_log/data/water_log_repository.dart';

import '../helpers/fakes.dart';

void main() {
  late AppDatabase db;
  late FixedClock clock;
  late WaterLogRepository logs;
  late ProfileRepository profiles;

  setUp(() async {
    db = memoryDb();
    clock = FixedClock(DateTime(2026, 12, 3, 12, 0));
    profiles = ProfileRepository(db, clock: clock);
    logs = WaterLogRepository(db, clock: clock);
    await profiles.ensureProfile();
  });
  tearDown(() => db.close());

  group('water logging', () {
    test('add / total / remaining update immediately', () async {
      await logs.add(amountMl: 250);
      clock.advance(const Duration(minutes: 1));
      await logs.add(amountMl: 500);
      expect(await logs.totalFor('2026-12-03'), 750);
      final s = await logs.summaries.recompute(
        await profiles.requireProfileId(),
        '2026-12-03',
      );
      expect(s.totalMl, 750);
      expect(s.targetMl, 2000);
      expect(s.goalMet, isFalse);
    });

    test(
      'double tap is rejected as duplicate; allowDuplicate overrides',
      () async {
        await logs.add(amountMl: 250);
        expect(
          () => logs.add(amountMl: 250),
          throwsA(isA<DuplicateEntryException>()),
        );
        await logs.add(amountMl: 250, allowDuplicate: true);
        expect(await logs.totalFor('2026-12-03'), 500);
        // A different amount is never a duplicate.
        await logs.add(amountMl: 200);
        expect(await logs.totalFor('2026-12-03'), 700);
      },
    );

    test('validation: range and future entries', () async {
      expect(() => logs.add(amountMl: 0), throwsArgumentError);
      expect(() => logs.add(amountMl: 6000), throwsArgumentError);
      expect(
        () => logs.add(
          amountMl: 200,
          at: clock.now().add(const Duration(hours: 1)),
        ),
        throwsArgumentError,
      );
    });

    test('historical entry counts toward its own day', () async {
      await logs.add(
        amountMl: 300,
        at: DateTime(2026, 12, 1, 9, 30),
        source: 'historical',
        note: 'Forgot to log',
      );
      expect(await logs.totalFor('2026-12-01'), 300);
      expect(await logs.totalFor('2026-12-03'), 0);
      final row = (await logs.range('2026-12-01', '2026-12-01')).single;
      expect(row.note, 'Forgot to log');
    });

    test('edit moves entry between days and updates both summaries', () async {
      final r = await logs.add(amountMl: 400);
      await logs.update(r.id, amountMl: 450, at: DateTime(2026, 12, 2, 20));
      expect(await logs.totalFor('2026-12-03'), 0);
      expect(await logs.totalFor('2026-12-02'), 450);
    });

    test(
      'delete is a tombstone (synced) and undo removes the latest',
      () async {
        await logs.add(amountMl: 100);
        clock.advance(const Duration(minutes: 1));
        await logs.add(amountMl: 200);
        final undone = await logs.undoLast();
        expect(undone!.amountMl, 200);
        expect(await logs.totalFor('2026-12-03'), 100);
        final all = await db.select(db.waterLogs).get();
        expect(all.length, 2, reason: 'row kept with deleted_at for sync');
        expect(all.where((r) => r.deletedAt != null).length, 1);
        final queue = await db.select(db.syncQueue).get();
        expect(
          queue.where((q) => q.entityTable == 'water_logs').length,
          2,
          reason: 'coalesced: one outbox row per entity',
        );
      },
    );

    test('changing the target never rewrites past days', () async {
      await logs.add(amountMl: 1800, at: DateTime(2026, 12, 2, 10));
      clock.current = DateTime(2026, 12, 3, 8);
      await profiles.setTarget(1500, source: 'doctor', doctorNote: 'Dr. R');
      final pid = await profiles.requireProfileId();
      final past = await logs.summaries.recompute(pid, '2026-12-02');
      expect(past.targetMl, 2000);
      expect(past.goalMet, isFalse);
      final today = await logs.summaries.recompute(pid, '2026-12-03');
      expect(today.targetMl, 1500);
      final hs = await profiles.hydrationSettings();
      expect(hs.targetSource, 'doctor');
      expect(hs.doctorNote, 'Dr. R');
    });

    test('target bounds are enforced', () async {
      expect(
        () => profiles.setTarget(100, source: 'manual'),
        throwsArgumentError,
      );
    });
  });

  group('containers', () {
    test('defaults created; add, edit, delete', () async {
      final repo = ContainerRepository(db, clock: clock);
      var list = await repo.watchAll().first;
      expect(list.map((c) => c.volumeMl), [150, 200, 300, 500]);
      await repo.save(name: 'Steel bottle', kind: 'bottle', volumeMl: 750);
      list = await repo.watchAll().first;
      final steel = list.firstWhere((c) => c.name == 'Steel bottle');
      await repo.save(
        id: steel.id,
        name: 'Steel bottle',
        kind: 'bottle',
        volumeMl: 1000,
      );
      await repo.delete(list.first.id);
      list = await repo.watchAll().first;
      expect(list.length, 4);
      expect(list.any((c) => c.volumeMl == 1000), isTrue);
      expect(
        () => repo.save(name: '', kind: 'glass', volumeMl: 200),
        throwsArgumentError,
      );
    });
  });

  group('analytics (real records)', () {
    test('weekly report: totals, average, completion, best day', () async {
      // Week of Mon 2026-11-30 .. Sun 2026-12-06; today is Thu 12-03.
      await logs.add(amountMl: 2000, at: DateTime(2026, 11, 30, 10));
      await logs.add(amountMl: 1000, at: DateTime(2026, 12, 1, 10));
      await logs.add(amountMl: 2500, at: DateTime(2026, 12, 2, 10));
      final a = AnalyticsService(db, clock: clock);
      final w = await a.week('2026-12-03');
      expect(w.days.length, 7);
      expect(w.days.first.day, '2026-11-30');
      expect(w.totalMl, 5500);
      expect(w.averageMl, (5500 / 3).round());
      expect(w.goalDays, 2);
      // 4 elapsed days (Mon..Thu), 2 met.
      expect(w.completionRate, 0.5);
      expect(w.bestDay!.day, '2026-12-02');
    });

    test('monthly + yearly comparison', () async {
      await logs.add(amountMl: 1000, at: DateTime(2026, 11, 15, 10));
      await logs.add(amountMl: 3000, at: DateTime(2026, 12, 1, 10));
      final a = AnalyticsService(db, clock: clock);
      final m = await a.month('2026-12-03');
      expect(m.days.length, 31);
      expect(m.totalMl, 3000);
      final y = await a.year(2026);
      expect(y[10].totalMl, 1000); // November
      expect(y[11].totalMl, 3000); // December
      expect(y[11].goalDays, 1);
    });

    test('day keys and ranges', () {
      expect(DayKey.weekStart('2026-12-06'), '2026-11-30');
      expect(DayKey.monthEnd('2026-02-10'), '2026-02-28');
      expect(DayKey.range('2026-12-30', '2027-01-02').length, 4);
    });
  });
}
