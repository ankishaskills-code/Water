import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../routing/app_router.dart';
import '../../../services/app_coordinator.dart';
import '../../../services/reminder/reminder_engine.dart';
import '../../../services/reminder/reminder_models.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../../onboarding/presentation/onboarding_screen.dart'
    show scheduleCompanion;
import 'widgets/schedule_fields.dart';

class ReminderSettingsScreen extends ConsumerStatefulWidget {
  const ReminderSettingsScreen({super.key});
  @override
  ConsumerState<ReminderSettingsScreen> createState() =>
      _ReminderSettingsScreenState();
}

class _ReminderSettingsScreenState
    extends ConsumerState<ReminderSettingsScreen> {
  ReminderConfig? _draft;
  bool _dirty = false;
  bool _saving = false;

  Future<void> _save() async {
    final d = _draft!;
    final err = d.validate();
    if (err != null) {
      context.toast(context.l10n.scheduleInvalid);
      return;
    }
    setState(() => _saving = true);
    await ref
        .read(profileRepositoryProvider)
        .saveSchedule(scheduleCompanion(d));
    await ref.read(appCoordinatorProvider).afterLocalChange();
    if (!mounted) return;
    setState(() {
      _saving = false;
      _dirty = false;
    });
    context.toast(context.l10n.saved);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final row = ref.watch(scheduleProvider).value;
    final hs = ref.watch(hydrationSettingsProvider).value;
    if (row == null || hs == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final saved = ReminderEngine.configFromRow(row);
    final c = _draft ?? saved;
    final next = ref.watch(nextReminderProvider).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.remindersTitle),
        actions: [
          IconButton(
            tooltip: l.reminderHistory,
            icon: const Icon(Icons.history),
            onPressed: () => context.push(Routes.reminderHistory),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: SwitchListTile(
                title: Text(
                  l.remindersEnabled,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  c.enabled
                      ? (next != null
                            ? l.nextReminderAt(Fmt.time(context, next))
                            : l.noMoreRemindersToday)
                      : l.remindersOff,
                ),
                value: c.enabled,
                onChanged: (v) async {
                  setState(() {
                    _draft = c.copyWith(enabled: v);
                  });
                  // Toggling takes effect immediately.
                  await ref
                      .read(profileRepositoryProvider)
                      .saveSchedule(scheduleCompanion(c.copyWith(enabled: v)));
                  await ref.read(appCoordinatorProvider).afterLocalChange();
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.local_drink_outlined),
                title: Text(l.doneAmount),
                subtitle: Text(l.doneAmountHelp),
                trailing: DropdownButton<int>(
                  value: hs.reminderAmountMl,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final v in {
                      100,
                      150,
                      200,
                      250,
                      300,
                      400,
                      500,
                      hs.reminderAmountMl,
                    }.toList()..sort())
                      DropdownMenuItem(value: v, child: Text(Fmt.ml(v))),
                  ],
                  onChanged: (v) async {
                    if (v == null) return;
                    await ref
                        .read(profileRepositoryProvider)
                        .setReminderAmount(v);
                    await ref.read(appCoordinatorProvider).afterLocalChange();
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.verified_user_outlined),
                title: Text(l.permissionGuideTitle),
                subtitle: Text(l.permissionGuideTeaser),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.permissionGuide),
              ),
            ),
          ),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: c.enabled ? 1 : 0.45,
            child: IgnorePointer(
              ignoring: !c.enabled,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ScheduleFields(
                      config: c,
                      onChanged: (n) => setState(() {
                        _draft = n;
                        _dirty = true;
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              l.reminderRulesNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
      floatingActionButton: _dirty
          ? FloatingActionButton.extended(
              onPressed: _saving ? null : _save,
              icon: const Icon(Icons.check),
              label: Text(l.save),
            )
          : null,
    );
  }
}
