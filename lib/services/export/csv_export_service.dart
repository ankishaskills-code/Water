import 'package:csv/csv.dart';
import 'package:drift/drift.dart';

import '../../database/app_database.dart';

/// Builds CSV exports from the local database (works offline, includes guest
/// data). Times are exported in ISO-8601 UTC plus the local day key.
class CsvExportService {
  CsvExportService(this.db);
  final AppDatabase db;

  static String _iso(DateTime? d) => d?.toUtc().toIso8601String() ?? '';

  String _csv(List<List<Object?>> rows) =>
      Csv().encode(rows.map((r) => r.map((c) => c ?? '').toList()).toList());

  Future<String> waterLogs({String? from, String? to}) async {
    final q = db.select(db.waterLogs)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.loggedAt)]);
    if (from != null && to != null) {
      q.where((t) => t.localDate.isBetweenValues(from, to));
    }
    final rows = await q.get();
    return _csv([
      ['id', 'local_date', 'logged_at_utc', 'amount_ml', 'source', 'note'],
      for (final r in rows)
        [r.id, r.localDate, _iso(r.loggedAt), r.amountMl, r.source, r.note],
    ]);
  }

  Future<String> dailySummaries({String? from, String? to}) async {
    final q = db.select(db.dailySummaries)
      ..orderBy([(t) => OrderingTerm.asc(t.localDate)]);
    if (from != null && to != null) {
      q.where((t) => t.localDate.isBetweenValues(from, to));
    }
    final rows = await q.get();
    return _csv([
      [
        'local_date',
        'total_ml',
        'target_ml',
        'goal_met',
        'entries',
        'reminders_done',
        'reminders_skipped',
        'reminders_missed',
      ],
      for (final r in rows)
        [
          r.localDate,
          r.totalMl,
          r.targetMl,
          r.goalMet ? 'yes' : 'no',
          r.entryCount,
          r.remindersDone,
          r.remindersSkipped,
          r.remindersMissed,
        ],
    ]);
  }

  Future<String> reminderEvents({String? from, String? to}) async {
    final q = db.select(db.reminderEvents)
      ..orderBy([
        (t) => OrderingTerm.asc(t.localDate),
        (t) => OrderingTerm.asc(t.slotMinute),
      ]);
    if (from != null && to != null) {
      q.where((t) => t.localDate.isBetweenValues(from, to));
    }
    final rows = await q.get();
    String hhmm(int m) =>
        '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';
    return _csv([
      [
        'local_date',
        'time',
        'status',
        'acted_at_utc',
        'snooze_count',
        'amount_ml',
      ],
      for (final r in rows)
        [
          r.localDate,
          hhmm(r.slotMinute),
          r.status,
          _iso(r.actedAt),
          r.snoozeCount,
          r.amountMl,
        ],
    ]);
  }
}
