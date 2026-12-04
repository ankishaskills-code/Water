import 'package:drift/drift.dart';

import '../../../core/time/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../database/app_database.dart';

class DayStat {
  const DayStat({
    required this.day,
    required this.totalMl,
    required this.targetMl,
    required this.entries,
  });
  final String day;
  final int totalMl;
  final int targetMl;
  final int entries;
  bool get goalMet => targetMl > 0 && totalMl >= targetMl;
  double get ratio => targetMl == 0 ? 0 : totalMl / targetMl;
}

class RangeReport {
  const RangeReport({
    required this.days,
    required this.remindersDone,
    required this.remindersSkipped,
    required this.remindersMissed,
    required this.today,
  });

  /// Every day in the range (future days included, with zero totals).
  final List<DayStat> days;
  final int remindersDone;
  final int remindersSkipped;
  final int remindersMissed;
  final String today;

  List<DayStat> get elapsed =>
      days.where((d) => d.day.compareTo(today) <= 0).toList();
  List<DayStat> get tracked => days.where((d) => d.entries > 0).toList();

  int get totalMl => days.fold(0, (s, d) => s + d.totalMl);

  /// Average over days that have at least one entry.
  int get averageMl => tracked.isEmpty ? 0 : (totalMl / tracked.length).round();

  /// Share of elapsed days on which the target was reached.
  double get completionRate {
    final e = elapsed;
    if (e.isEmpty) return 0;
    return e.where((d) => d.goalMet).length / e.length;
  }

  int get goalDays => days.where((d) => d.goalMet).length;

  DayStat? get bestDay {
    final t = tracked;
    if (t.isEmpty) return null;
    return t.reduce((a, b) => b.totalMl > a.totalMl ? b : a);
  }

  /// Longest run of consecutive goal days ending today (or yesterday).
  int get currentStreak {
    var streak = 0;
    for (final d in elapsed.reversed) {
      if (d.goalMet) {
        streak++;
      } else if (d.day != today) {
        break;
      }
    }
    return streak;
  }
}

class MonthStat {
  const MonthStat({
    required this.month,
    required this.totalMl,
    required this.trackedDays,
    required this.goalDays,
  });
  final int month;
  final int totalMl;
  final int trackedDays;
  final int goalDays;
  int get averageMl => trackedDays == 0 ? 0 : (totalMl / trackedDays).round();
}

/// Builds reports from the real records (water_logs, reminder_events and the
/// per-day targets in daily_summaries) — never from sample data.
class AnalyticsService {
  AnalyticsService(this.db, {this._clock = const SystemClock()});
  final AppDatabase db;
  final Clock _clock;

  Future<RangeReport> range(String from, String to) async {
    final today = DayKey.of(_clock.now());
    final settings = await (db.select(
      db.hydrationSettings,
    )..limit(1)).getSingle();

    final sum = db.waterLogs.amountMl.sum();
    final cnt = db.waterLogs.id.count();
    final rows =
        await (db.selectOnly(db.waterLogs)
              ..addColumns([db.waterLogs.localDate, sum, cnt])
              ..where(
                db.waterLogs.deletedAt.isNull() &
                    db.waterLogs.localDate.isBetweenValues(from, to),
              )
              ..groupBy([db.waterLogs.localDate]))
            .get();
    final totals = {
      for (final r in rows)
        r.read(db.waterLogs.localDate)!: (r.read(sum) ?? 0, r.read(cnt) ?? 0),
    };

    final summaries = await (db.select(
      db.dailySummaries,
    )..where((t) => t.localDate.isBetweenValues(from, to))).get();
    final targets = {for (final s in summaries) s.localDate: s.targetMl};

    final statusCount = db.reminderEvents.id.count();
    final ev =
        await (db.selectOnly(db.reminderEvents)
              ..addColumns([db.reminderEvents.status, statusCount])
              ..where(db.reminderEvents.localDate.isBetweenValues(from, to))
              ..groupBy([db.reminderEvents.status]))
            .get();
    int evc(String s) => ev
        .where((r) => r.read(db.reminderEvents.status) == s)
        .fold(0, (a, r) => a + (r.read(statusCount) ?? 0));

    final days = [
      for (final d in DayKey.range(from, to))
        DayStat(
          day: d,
          totalMl: totals[d]?.$1 ?? 0,
          entries: totals[d]?.$2 ?? 0,
          targetMl: targets[d] ?? settings.dailyTargetMl,
        ),
    ];
    return RangeReport(
      days: days,
      remindersDone: evc('done'),
      remindersSkipped: evc('skipped'),
      remindersMissed: evc('missed'),
      today: today,
    );
  }

  Future<RangeReport> week(String anyDay) {
    final start = DayKey.weekStart(anyDay);
    return range(start, DayKey.addDays(start, 6));
  }

  Future<RangeReport> month(String anyDay) =>
      range(DayKey.monthStart(anyDay), DayKey.monthEnd(anyDay));

  Future<List<MonthStat>> year(int year) async {
    final r = await range('$year-01-01', '$year-12-31');
    return [
      for (var m = 1; m <= 12; m++)
        () {
          final prefix = '$year-${m.toString().padLeft(2, '0')}';
          final days = r.days.where((d) => d.day.startsWith(prefix));
          return MonthStat(
            month: m,
            totalMl: days.fold(0, (s, d) => s + d.totalMl),
            trackedDays: days.where((d) => d.entries > 0).length,
            goalDays: days.where((d) => d.goalMet && d.entries > 0).length,
          );
        }(),
    ];
  }
}
