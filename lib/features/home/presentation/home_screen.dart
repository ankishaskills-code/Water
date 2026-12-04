import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_utils.dart';
import '../../../database/app_database.dart';
import '../../../routing/app_router.dart';
import '../../../services/app_coordinator.dart';
import '../../../services/reminder/reminder_engine.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../../update/presentation/update_banner.dart';
import '../../water_log/application/water_actions.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const quickAmounts = [100, 150, 200, 250, 300, 500];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final day = ref.watch(todayProvider).value;
    final hs = ref.watch(hydrationSettingsProvider).value;
    final profile = ref.watch(profileProvider).value;
    if (day == null || hs == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final logs = ref.watch(dayLogsProvider(day)).value ?? const <WaterLogRow>[];
    final events =
        ref.watch(dayEventsProvider(day)).value ?? const <ReminderEventRow>[];
    final total = logs.fold<int>(0, (s, e) => s + e.amountMl);
    final target = hs.dailyTargetMl;
    final remaining = (target - total).clamp(0, target);
    final pct = target == 0 ? 0 : (total * 100 / target).round();
    final open = ref.watch(openReminderProvider);
    final next = ref.watch(nextReminderProvider).value;
    final actions = WaterActions(ref);
    final name = profile?.displayName;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(appCoordinatorProvider).onResume(),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            children: [
              const UpdateBanner(),
              Text(
                name == null ? l.helloGuest : l.helloName(name),
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(
                Fmt.date(context, DayKey.parse(day)),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    children: [
                      ProgressRing(
                        progress: target == 0 ? 0 : total / target,
                        center: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              Fmt.ml(total),
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            Text(l.ofTarget(Fmt.ml(target))),
                            const SizedBox(height: 4),
                            Text(
                              '$pct%',
                              style: const TextStyle(
                                color: AppColors.waterBlue,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        remaining == 0
                            ? l.goalReachedToday
                            : l.remainingToday(Fmt.ml(remaining)),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: remaining == 0 ? AppColors.success : null,
                        ),
                      ),
                      if (hs.targetSource == 'doctor')
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            l.doctorTargetBadge,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (open != null) ...[
                const SizedBox(height: 12),
                _OpenReminderCard(event: open),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatTile(
                      icon: Icons.alarm,
                      label: l.nextReminder,
                      value: next == null ? '—' : Fmt.time(context, next),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatTile(
                      icon: Icons.task_alt,
                      label: l.remindersStatus,
                      value: _statusLine(events),
                    ),
                  ),
                ],
              ),
              SectionTitle(
                l.quickAdd,
                trailing: TextButton.icon(
                  onPressed: () => actions.undoLast(context),
                  icon: const Icon(Icons.undo, size: 18),
                  label: Text(l.undoLast),
                ),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final a in quickAmounts)
                    ActionChip(
                      avatar: const Icon(Icons.water_drop, size: 18),
                      label: Text('$a ml'),
                      onPressed: () => actions.add(context, amountMl: a),
                    ),
                  ActionChip(
                    avatar: const Icon(Icons.edit, size: 18),
                    label: Text(l.customAmount),
                    onPressed: () => context.push(Routes.addWater),
                  ),
                ],
              ),
              _ContainersRow(actions: actions),
              SectionTitle(l.todaysHistory),
              if (logs.isEmpty)
                EmptyState(
                  icon: Icons.water_drop_outlined,
                  message: l.noEntriesYet,
                )
              else
                Card(
                  child: Column(
                    children: [
                      for (final log in logs)
                        _LogTile(log: log, actions: actions),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Routes.addWater),
        icon: const Icon(Icons.add),
        label: Text(l.addWater),
      ),
    );
  }

  /// "done / reminders so far today".
  String _statusLine(List<ReminderEventRow> events) {
    final done = events.where((e) => e.status == 'done').length;
    return '$done / ${events.length}';
  }
}

class _ContainersRow extends ConsumerWidget {
  const _ContainersRow({required this.actions});
  final WaterActions actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(containersProvider).value ?? const [];
    if (list.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
        height: 84,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: list.length + 1,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, i) {
            if (i == list.length) {
              return _ContainerCard(
                icon: Icons.tune,
                title: context.l10n.manage,
                subtitle: '',
                onTap: () => context.push(Routes.containers),
              );
            }
            final c = list[i];
            return _ContainerCard(
              icon: c.kind == 'bottle' ? Icons.water : Icons.local_drink,
              title: c.name,
              subtitle: Fmt.ml(c.volumeMl),
              onTap: () => actions.add(
                context,
                amountMl: c.volumeMl,
                source: 'container',
                containerId: c.id,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ContainerCard extends StatelessWidget {
  const _ContainerCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 110,
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.waterBlue, size: 20),
              const Spacer(),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (subtitle.isNotEmpty)
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    ),
  );
}

class _LogTile extends StatelessWidget {
  const _LogTile({required this.log, required this.actions});
  final WaterLogRow log;
  final WaterActions actions;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Dismissible(
      key: ValueKey(log.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Theme.of(context).colorScheme.errorContainer,
        child: const Icon(Icons.delete_outline),
      ),
      confirmDismiss: (_) => confirm(
        context,
        title: l.deleteEntry,
        message: l.deleteEntryMessage(Fmt.ml(log.amountMl)),
        confirmLabel: l.delete,
        destructive: true,
      ),
      onDismissed: (_) => actions.delete(context, log.id),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.skyBlue.withValues(alpha: 0.18),
          child: Icon(
            log.source == 'reminder' ? Icons.alarm_on : Icons.water_drop,
            color: AppColors.waterBlue,
            size: 20,
          ),
        ),
        title: Text(
          Fmt.ml(log.amountMl),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          [
            Fmt.time(context, log.loggedAt),
            if (log.source == 'reminder') l.viaReminder,
            if (log.note != null) log.note!,
          ].join(' · '),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('${Routes.addWater}?edit=${log.id}'),
      ),
    );
  }
}

/// Pending reminder on the dashboard — the in-app equivalent of the
/// notification's Done / Snooze / Skip buttons.
class _OpenReminderCard extends ConsumerWidget {
  const _OpenReminderCard({required this.event});
  final ReminderEventRow event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final engine = ref.read(reminderEngineProvider);
    final amount =
        ref.watch(hydrationSettingsProvider).value?.reminderAmountMl ?? 250;
    final snoozed = event.status == 'snoozed';
    Future<void> after(ActionOutcome _) async {
      await ref.read(appCoordinatorProvider).afterLocalChange();
    }

    return Card(
      color: AppColors.waterBlue.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.notifications_active,
                  color: AppColors.waterBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    snoozed && event.snoozedUntil != null
                        ? l.reminderSnoozedUntil(
                            Fmt.time(context, event.snoozedUntil!),
                          )
                        : l.reminderPendingSince(
                            Fmt.minute(context, event.slotMinute),
                          ),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              l.reminderPendingHelp,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () async => after(
                      await engine.markDone(event.localDate, event.slotMinute),
                    ),
                    child: Text(l.doneWithAmount(Fmt.ml(amount))),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.outlined(
                  tooltip: l.chooseAmount,
                  onPressed: () => context.push(
                    Routes.reminder(event.localDate, event.slotMinute),
                  ),
                  icon: const Icon(Icons.tune),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async => after(
                      await engine.snooze(event.localDate, event.slotMinute),
                    ),
                    icon: const Icon(Icons.snooze),
                    label: Text(l.snooze),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async => after(
                      await engine.skip(event.localDate, event.slotMinute),
                    ),
                    icon: const Icon(Icons.skip_next),
                    label: Text(l.skip),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
