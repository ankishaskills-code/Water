import 'package:drift/drift.dart' hide Column;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_utils.dart';
import '../../../database/app_database.dart';
import '../../../routing/app_router.dart';
import '../../../services/reminder/reminder_models.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import 'reminder_action_screen.dart';

final _historyProvider = StreamProvider.autoDispose<List<ReminderEventRow>>((
  ref,
) {
  ref.watch(refreshTickProvider);
  final db = ref.watch(databaseProvider);
  final from = DayKey.addDays(DayKey.of(DateTime.now()), -30);
  return (db.select(db.reminderEvents)
        ..where((t) => t.localDate.isBiggerOrEqualValue(from))
        ..orderBy([
          (t) => OrderingTerm.desc(t.localDate),
          (t) => OrderingTerm.desc(t.slotMinute),
        ]))
      .watch();
});

class ReminderHistoryScreen extends ConsumerWidget {
  const ReminderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final events = ref.watch(_historyProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.reminderHistory)),
      body: events.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) {
          if (list.isEmpty) {
            return EmptyState(
              icon: Icons.history,
              message: l.noReminderHistory,
            );
          }
          final byDay = <String, List<ReminderEventRow>>{};
          for (final e in list) {
            byDay.putIfAbsent(e.localDate, () => []).add(e);
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final entry in byDay.entries) ...[
                SectionTitle(
                  Fmt.date(context, DayKey.parse(entry.key)),
                  trailing: Text(
                    l.doneCount(
                      entry.value.where((e) => e.status == 'done').length,
                    ),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      for (final e in entry.value)
                        ListTile(
                          leading: _StatusIcon(status: e.status),
                          title: Text(Fmt.minute(context, e.slotMinute)),
                          subtitle: Text(
                            [
                              reminderStatusLabel(context, e.status),
                              if (e.amountMl != null) Fmt.ml(e.amountMl!),
                              if (e.snoozeCount > 0)
                                l.snoozedTimes(e.snoozeCount),
                              if (e.actedAt != null)
                                l.atTime(Fmt.time(context, e.actedAt!)),
                            ].join(' · '),
                          ),
                          trailing: e.status == 'done' || e.status == 'skipped'
                              ? null
                              : const Icon(Icons.chevron_right),
                          onTap: e.status == 'done' || e.status == 'skipped'
                              ? null
                              : () => context.push(
                                  Routes.reminder(e.localDate, e.slotMinute),
                                ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (ReminderStatus.parse(status)) {
      ReminderStatus.done => (Icons.check_circle, AppColors.success),
      ReminderStatus.skipped => (Icons.skip_next, AppColors.muted),
      ReminderStatus.missed => (Icons.remove_circle_outline, AppColors.warning),
      ReminderStatus.snoozed => (Icons.snooze, AppColors.waterBlue),
      ReminderStatus.goalReached => (
        Icons.emoji_events_outlined,
        AppColors.success,
      ),
      ReminderStatus.pending => (
        Icons.notifications_active,
        AppColors.waterBlue,
      ),
    };
    return Icon(icon, color: color);
  }
}
