import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_utils.dart';
import '../../../routing/app_router.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../../reminders/presentation/reminder_action_screen.dart'
    show reminderStatusLabel;
import 'analytics_screen.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});
  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  String? _month;
  String? _selected;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final q = GoRouterState.of(context).uri.queryParameters['day'];
    if (q != null && _selected == null) {
      _selected = q;
      _month = DayKey.monthStart(q);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = ref.watch(todayProvider).value ?? DayKey.of(DateTime.now());
    final current = DayKey.monthStart(today);
    final start = _month ?? current;
    final selected = _selected ?? today;
    final d = DayKey.parse(start);
    final report = ref.watch(
      rangeReportProvider((start, DayKey.monthEnd(start))),
    );
    final logs = ref.watch(dayLogsProvider(selected)).value ?? const [];
    final events = ref.watch(dayEventsProvider(selected)).value ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l.calendar)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => setState(
                  () => _month = DayKey.of(DateTime(d.year, d.month - 1, 1)),
                ),
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Text(
                  Fmt.monthYear(context, d),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                onPressed: start == current
                    ? null
                    : () => setState(
                        () => _month = DayKey.of(
                          DateTime(d.year, d.month + 1, 1),
                        ),
                      ),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          report.when(
            loading: () => const SizedBox(
              height: 280,
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Text('$e'),
            data: (r) => Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: HydrationCalendarGrid(
                  report: r,
                  selected: selected,
                  onTap: (day) => setState(() => _selected = day),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _legend(AppColors.skyBlue.withValues(alpha: 0.35), l.legendLow),
                const SizedBox(width: 16),
                _legend(AppColors.waterBlue, l.legendGoal),
              ],
            ),
          ),
          SectionTitle(
            Fmt.date(context, DayKey.parse(selected)),
            trailing: Text(
              Fmt.ml(logs.fold<int>(0, (s, e) => s + e.amountMl)),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          if (logs.isEmpty && events.isEmpty)
            EmptyState(icon: Icons.event_busy, message: l.noDataForDay)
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
                      subtitle: e.note == null ? null : Text(e.note!),
                      trailing: Text(Fmt.time(context, e.loggedAt)),
                      onTap: () =>
                          context.push('${Routes.addWater}?edit=${e.id}'),
                    ),
                  for (final ev in events)
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.alarm, color: AppColors.muted),
                      title: Text(Fmt.minute(context, ev.slotMinute)),
                      trailing: Text(reminderStatusLabel(context, ev.status)),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _legend(Color c, String label) => Row(
    children: [
      Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: c,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      const SizedBox(width: 6),
      Text(label, style: Theme.of(context).textTheme.bodySmall),
    ],
  );
}
