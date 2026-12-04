import 'package:drift/drift.dart';

import '../../../core/time/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../database/app_database.dart';
import '../../../database/outbox.dart';

/// Maintains `daily_summaries`: one row per local day with the total intake,
/// the target *in force on that day*, and reminder outcome counts. Always
/// recomputed from the source rows (water_logs / reminder_events), so it can
/// never drift out of sync with them.
class DailySummaryService {
  DailySummaryService(this.db, {this._clock = const SystemClock()})
    : _outbox = Outbox(db);

  final AppDatabase db;
  final Clock _clock;
  final Outbox _outbox;

  Future<DailySummaryRow> recompute(String profileId, String day) async {
    final today = DayKey.of(_clock.now());
    final settings = await (db.select(
      db.hydrationSettings,
    )..where((t) => t.profileId.equals(profileId))).getSingle();

    final logs =
        await (db.select(db.waterLogs)..where(
              (t) =>
                  t.profileId.equals(profileId) &
                  t.localDate.equals(day) &
                  t.deletedAt.isNull(),
            ))
            .get();
    final total = logs.fold<int>(0, (s, l) => s + l.amountMl);

    final events =
        await (db.select(db.reminderEvents)..where(
              (t) => t.profileId.equals(profileId) & t.localDate.equals(day),
            ))
            .get();
    int count(String s) => events.where((e) => e.status == s).length;

    final id = Ids.dailySummary(profileId, day);
    final existing = await (db.select(
      db.dailySummaries,
    )..where((t) => t.id.equals(id))).getSingleOrNull();

    // Past days keep the target they had; today (and future-dated entries)
    // follow the current target.
    final target = (existing != null && day.compareTo(today) < 0)
        ? existing.targetMl
        : settings.dailyTargetMl;

    final now = _clock.now().toUtc();
    final row = DailySummariesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDate: Value(day),
      totalMl: Value(total),
      targetMl: Value(target),
      entryCount: Value(logs.length),
      remindersDone: Value(count('done')),
      remindersSkipped: Value(count('skipped')),
      remindersMissed: Value(count('missed')),
      goalMet: Value(total >= target),
      createdAt: Value(existing?.createdAt ?? now),
      updatedAt: Value(now),
    );
    await db.into(db.dailySummaries).insertOnConflictUpdate(row);
    await _outbox.enqueue(SyncTables.dailySummaries, id);
    return (db.select(
      db.dailySummaries,
    )..where((t) => t.id.equals(id))).getSingle();
  }

  Future<List<DailySummaryRow>> range(
    String profileId,
    String from,
    String to,
  ) =>
      (db.select(db.dailySummaries)
            ..where(
              (t) =>
                  t.profileId.equals(profileId) &
                  t.localDate.isBetweenValues(from, to),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.localDate)]))
          .get();

  Stream<List<DailySummaryRow>> watchRange(
    String profileId,
    String from,
    String to,
  ) =>
      (db.select(db.dailySummaries)
            ..where(
              (t) =>
                  t.profileId.equals(profileId) &
                  t.localDate.isBetweenValues(from, to),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.localDate)]))
          .watch();
}
