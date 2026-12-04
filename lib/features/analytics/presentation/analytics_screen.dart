import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_utils.dart';
import '../../../routing/app_router.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../data/analytics_service.dart';

final analyticsServiceProvider = Provider(
  (ref) => AnalyticsService(
    ref.watch(databaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

/// Re-evaluates reports when data for today changes.
final _dataVersionProvider = Provider<Object?>((ref) {
  final day = ref.watch(todayProvider).value;
  if (day == null) return null;
  return (
    ref.watch(dayLogsProvider(day)).value?.length,
    ref
        .watch(dayLogsProvider(day))
        .value
        ?.fold<int>(0, (s, l) => s + l.amountMl),
    ref.watch(dayEventsProvider(day)).value?.map((e) => e.status).join(),
    ref.watch(hydrationSettingsProvider).value?.dailyTargetMl,
    ref.watch(refreshTickProvider),
  );
});

final rangeReportProvider = FutureProvider.autoDispose
    .family<RangeReport, (String, String)>((ref, r) {
      ref.watch(_dataVersionProvider);
      return ref.watch(analyticsServiceProvider).range(r.$1, r.$2);
    });

final yearReportProvider = FutureProvider.autoDispose
    .family<List<MonthStat>, int>((ref, y) {
      ref.watch(_dataVersionProvider);
      return ref.watch(analyticsServiceProvider).year(y);
    });

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l.reportsTitle),
          actions: [
            IconButton(
              tooltip: l.calendar,
              onPressed: () => context.push(Routes.calendar),
              icon: const Icon(Icons.calendar_month_outlined),
            ),
            IconButton(
              tooltip: l.exportData,
              onPressed: () => context.push(Routes.export),
              icon: const Icon(Icons.ios_share),
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(text: l.daily),
              Tab(text: l.weekly),
              Tab(text: l.monthly),
              Tab(text: l.yearly),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_DailyTab(), _WeeklyTab(), _MonthlyTab(), _YearlyTab()],
        ),
      ),
    );
  }
}

/// Day navigation (◀ label ▶) used by all tabs.
class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.label,
    required this.onPrev,
    required this.onNext,
  });
  final String label;
  final VoidCallback onPrev;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton(onPressed: onPrev, icon: const Icon(Icons.chevron_left)),
      Expanded(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      IconButton(onPressed: onNext, icon: const Icon(Icons.chevron_right)),
    ],
  );
}

Widget _asyncReport<T>(AsyncValue<T> v, Widget Function(T) builder) => v.when(
  loading: () => const Padding(
    padding: EdgeInsets.all(48),
    child: Center(child: CircularProgressIndicator()),
  ),
  error: (e, _) =>
      Padding(padding: const EdgeInsets.all(24), child: Text('$e')),
  data: builder,
);

// ---------------------------------------------------------------- daily

class _DailyTab extends ConsumerStatefulWidget {
  const _DailyTab();
  @override
  ConsumerState<_DailyTab> createState() => _DailyTabState();
}

class _DailyTabState extends ConsumerState<_DailyTab> {
  String? _day;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = ref.watch(todayProvider).value ?? DayKey.of(DateTime.now());
    final day = _day ?? today;
    final report = ref.watch(rangeReportProvider((day, day)));
    final logs = ref.watch(dayLogsProvider(day)).value ?? const [];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Stepper(
          label: Fmt.date(context, DayKey.parse(day)),
          onPrev: () => setState(() => _day = DayKey.addDays(day, -1)),
          onNext: day == today
              ? null
              : () => setState(() => _day = DayKey.addDays(day, 1)),
        ),
        _asyncReport(report, (r) {
          final d = r.days.single;
          final remaining = (d.targetMl - d.totalMl).clamp(0, d.targetMl);
          return Column(
            children: [
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.6,
                children: [
                  StatTile(
                    icon: Icons.water_drop,
                    label: l.totalConsumed,
                    value: Fmt.ml(d.totalMl),
                  ),
                  StatTile(
                    icon: Icons.flag_outlined,
                    label: l.dailyTarget,
                    value: Fmt.ml(d.targetMl),
                  ),
                  StatTile(
                    icon: Icons.hourglass_bottom,
                    label: l.remaining,
                    value: Fmt.ml(remaining),
                  ),
                  StatTile(
                    icon: Icons.percent,
                    label: l.completion,
                    value: '${(d.ratio * 100).round()}%',
                  ),
                  StatTile(
                    icon: Icons.check_circle_outline,
                    label: l.completedReminders,
                    value: '${r.remindersDone}',
                  ),
                  StatTile(
                    icon: Icons.skip_next,
                    label: l.skippedReminders,
                    value: '${r.remindersSkipped}',
                  ),
                ],
              ),
              SectionTitle(l.entries),
              if (logs.isEmpty)
                EmptyState(
                  icon: Icons.water_drop_outlined,
                  message: l.noEntriesYet,
                )
              else
                Card(
                  child: Column(
                    children: [
                      for (final e in logs)
                        ListTile(
                          dense: true,
                          leading: const Icon(
                            Icons.water_drop,
                            color: AppColors.waterBlue,
                          ),
                          title: Text(Fmt.ml(e.amountMl)),
                          trailing: Text(Fmt.time(context, e.loggedAt)),
                          onTap: () =>
                              context.push('${Routes.addWater}?edit=${e.id}'),
                        ),
                    ],
                  ),
                ),
            ],
          );
        }),
      ],
    );
  }
}

// --------------------------------------------------------------- weekly

class _WeeklyTab extends ConsumerStatefulWidget {
  const _WeeklyTab();
  @override
  ConsumerState<_WeeklyTab> createState() => _WeeklyTabState();
}

class _WeeklyTabState extends ConsumerState<_WeeklyTab> {
  String? _start;

  @override
  Widget build(BuildContext context) {
    final today = ref.watch(todayProvider).value ?? DayKey.of(DateTime.now());
    final current = DayKey.weekStart(today);
    final start = _start ?? current;
    final end = DayKey.addDays(start, 6);
    final report = ref.watch(rangeReportProvider((start, end)));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Stepper(
          label:
              '${Fmt.date(context, DayKey.parse(start))} – ${Fmt.date(context, DayKey.parse(end))}',
          onPrev: () => setState(() => _start = DayKey.addDays(start, -7)),
          onNext: start == current
              ? null
              : () => setState(() => _start = DayKey.addDays(start, 7)),
        ),
        _asyncReport(
          report,
          (r) => Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 20, 16, 8),
                  child: SizedBox(
                    height: 220,
                    child: IntakeBarChart(
                      days: r.days,
                      label: (d) => Fmt.shortDay(context, DayKey.parse(d.day)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _summaryRow(context, r),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _summaryRow(BuildContext context, RangeReport r) {
  final l = context.l10n;
  return GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    mainAxisSpacing: 12,
    crossAxisSpacing: 12,
    childAspectRatio: 1.6,
    children: [
      StatTile(
        icon: Icons.show_chart,
        label: l.averageIntake,
        value: Fmt.ml(r.averageMl),
      ),
      StatTile(
        icon: Icons.percent,
        label: l.completionRate,
        value: '${(r.completionRate * 100).round()}%',
      ),
      StatTile(
        icon: Icons.emoji_events_outlined,
        label: l.bestDay,
        value: r.bestDay == null
            ? '—'
            : '${Fmt.shortDay(context, DayKey.parse(r.bestDay!.day))} · ${Fmt.ml(r.bestDay!.totalMl)}',
      ),
      StatTile(
        icon: Icons.local_fire_department_outlined,
        label: l.goalDays,
        value: '${r.goalDays}',
      ),
    ],
  );
}

/// Bar per day with a dashed target line.
class IntakeBarChart extends StatelessWidget {
  const IntakeBarChart({super.key, required this.days, required this.label});
  final List<DayStat> days;
  final String Function(DayStat) label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final maxTarget = days.fold<int>(
      0,
      (m, d) => d.targetMl > m ? d.targetMl : m,
    );
    final maxTotal = days.fold<int>(0, (m, d) => d.totalMl > m ? d.totalMl : m);
    final maxY = ((maxTotal > maxTarget ? maxTotal : maxTarget) * 1.15)
        .clamp(500, double.infinity)
        .toDouble();
    final step = days.length > 10 ? (days.length / 6).ceil() : 1;
    return BarChart(
      BarChartData(
        maxY: maxY,
        alignment: BarChartAlignment.spaceAround,
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, _, rod, _) => BarTooltipItem(
              Fmt.ml(rod.toY.round()),
              const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            if (maxTarget > 0)
              HorizontalLine(
                y: maxTarget.toDouble(),
                color: AppColors.success.withValues(alpha: 0.7),
                strokeWidth: 1.5,
                dashArray: [6, 4],
              ),
          ],
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: maxY / 4,
              getTitlesWidget: (v, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  v >= 1000
                      ? '${(v / 1000).toStringAsFixed(1)}L'
                      : v.round().toString(),
                  style: TextStyle(
                    fontSize: 10,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (v, meta) {
                final i = v.toInt();
                if (i < 0 || i >= days.length || i % step != 0) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    label(days[i]),
                    style: TextStyle(
                      fontSize: 10,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: [
          for (var i = 0; i < days.length; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: days[i].totalMl.toDouble(),
                  width: days.length > 10 ? 6 : 18,
                  color: days[i].goalMet
                      ? AppColors.waterBlue
                      : AppColors.skyBlue,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------- monthly

class _MonthlyTab extends ConsumerStatefulWidget {
  const _MonthlyTab();
  @override
  ConsumerState<_MonthlyTab> createState() => _MonthlyTabState();
}

class _MonthlyTabState extends ConsumerState<_MonthlyTab> {
  String? _month;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = ref.watch(todayProvider).value ?? DayKey.of(DateTime.now());
    final current = DayKey.monthStart(today);
    final start = _month ?? current;
    final end = DayKey.monthEnd(start);
    final report = ref.watch(rangeReportProvider((start, end)));
    final d = DayKey.parse(start);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Stepper(
          label: Fmt.monthYear(context, d),
          onPrev: () => setState(
            () => _month = DayKey.of(DateTime(d.year, d.month - 1, 1)),
          ),
          onNext: start == current
              ? null
              : () => setState(
                  () => _month = DayKey.of(DateTime(d.year, d.month + 1, 1)),
                ),
        ),
        _asyncReport(
          report,
          (r) => Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: HydrationCalendarGrid(
                    report: r,
                    onTap: (day) => context.push('${Routes.calendar}?day=$day'),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 20, 16, 8),
                  child: SizedBox(
                    height: 200,
                    child: IntakeBarChart(
                      days: r.days,
                      label: (s) => '${DayKey.parse(s.day).day}',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _summaryRow(context, r),
              const SizedBox(height: 8),
              Text(l.averageNote, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

/// Month grid coloured by how much of the day's target was reached.
class HydrationCalendarGrid extends StatelessWidget {
  const HydrationCalendarGrid({
    super.key,
    required this.report,
    this.onTap,
    this.selected,
  });
  final RangeReport report;
  final void Function(String day)? onTap;
  final String? selected;

  @override
  Widget build(BuildContext context) {
    final first = DayKey.parse(report.days.first.day);
    final leading = first.weekday - 1;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Center(
                  child: Text(
                    Fmt.shortDay(context, DateTime(2026, 11, 30 + i)),
                    style: TextStyle(
                      fontSize: 11,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          children: [
            for (var i = 0; i < leading; i++) const SizedBox.shrink(),
            for (final d in report.days)
              _CalendarCell(
                stat: d,
                isFuture: d.day.compareTo(report.today) > 0,
                isToday: d.day == report.today,
                isSelected: d.day == selected,
                onTap: onTap == null ? null : () => onTap!(d.day),
              ),
          ],
        ),
      ],
    );
  }
}

class _CalendarCell extends StatelessWidget {
  const _CalendarCell({
    required this.stat,
    required this.isFuture,
    required this.isToday,
    required this.isSelected,
    this.onTap,
  });
  final DayStat stat;
  final bool isFuture;
  final bool isToday;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ratio = stat.ratio.clamp(0.0, 1.0);
    final bg = isFuture || stat.entries == 0
        ? scheme.surfaceContainerHighest.withValues(alpha: 0.4)
        : Color.lerp(
            AppColors.skyBlue.withValues(alpha: 0.25),
            AppColors.waterBlue,
            ratio,
          )!;
    final dark = !isFuture && stat.entries > 0 && ratio > 0.55;
    return InkWell(
      onTap: isFuture ? null : onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: isSelected || isToday
              ? Border.all(color: scheme.primary, width: isSelected ? 2.5 : 1.5)
              : null,
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                '${DayKey.parse(stat.day).day}',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: dark ? Colors.white : scheme.onSurface,
                ),
              ),
            ),
            if (stat.goalMet && !isFuture)
              const Positioned(
                right: 3,
                top: 3,
                child: Icon(Icons.check, size: 10, color: Colors.white),
              ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------------------- yearly

class _YearlyTab extends ConsumerStatefulWidget {
  const _YearlyTab();
  @override
  ConsumerState<_YearlyTab> createState() => _YearlyTabState();
}

class _YearlyTabState extends ConsumerState<_YearlyTab> {
  int? _year;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final current = DateTime.now().year;
    final year = _year ?? current;
    final report = ref.watch(yearReportProvider(year));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Stepper(
          label: '$year',
          onPrev: () => setState(() => _year = year - 1),
          onNext: year == current
              ? null
              : () => setState(() => _year = year + 1),
        ),
        _asyncReport(report, (months) {
          final days = [
            for (final m in months)
              DayStat(
                day: DayKey.of(DateTime(year, m.month, 1)),
                totalMl: m.averageMl,
                targetMl: 0,
                entries: m.trackedDays,
              ),
          ];
          return Column(
            children: [
              Text(
                l.monthlyAverageChart,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 20, 16, 8),
                  child: SizedBox(
                    height: 220,
                    child: IntakeBarChart(
                      days: days,
                      label: (d) =>
                          Fmt.shortMonth(context, DayKey.parse(d.day)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    for (final m in months)
                      ListTile(
                        dense: true,
                        title: Text(
                          Fmt.monthYear(context, DateTime(year, m.month)),
                        ),
                        subtitle: Text(
                          l.monthLine(
                            Fmt.ml(m.totalMl),
                            m.trackedDays,
                            m.goalDays,
                          ),
                        ),
                        trailing: Text(
                          Fmt.ml(m.averageMl),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        }),
      ],
    );
  }
}
