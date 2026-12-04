import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../notifications/alarm_window.dart';
import '../../../core/utils/date_utils.dart';
import '../../../services/app_coordinator.dart';
import '../../../services/reminder/reminder_engine.dart';
import '../../../services/reminder/reminder_models.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import 'widgets/alarm_ring_view.dart';

/// The alarm screen. Opened by tapping a reminder, or full screen over the
/// lock screen when the alarm fires: confirm with the amount actually drunk,
/// or snooze. There is no Skip — the reminder stays until Done.
class ReminderActionScreen extends ConsumerStatefulWidget {
  const ReminderActionScreen({
    super.key,
    required this.day,
    required this.slot,
    this.alarm = false,
  });
  final String day;
  final int slot;

  /// Opened by the alarm (not from the app): ring until answered.
  final bool alarm;

  @override
  ConsumerState<ReminderActionScreen> createState() =>
      _ReminderActionScreenState();
}

class _ReminderActionScreenState extends ConsumerState<ReminderActionScreen> {
  final _custom = TextEditingController();
  int? _amount;
  bool _busy = false;

  bool _ringing = false;

  /// Alarm mode shows the big ringing screen; this switches to the full
  /// form (choose another amount).
  bool _detailed = false;

  @override
  void initState() {
    super.initState();
    if (widget.alarm) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _startAlarm());
    }
  }

  Future<void> _startAlarm() async {
    final engine = ref.read(reminderEngineProvider);
    final p = await ref.read(profileRepositoryProvider).currentProfile();
    if (p == null || !mounted) return;
    final e = await engine.event(p.id, widget.day, widget.slot);
    final open = e == null || ReminderStatus.parse(e.status).isOpen;
    if (!open || !mounted) return;
    // This screen takes over the ringing (started before the notification
    // is cleared, so the tone does not stop in between).
    await AlarmWindow.startRinging(
      soundUri: (await ref.read(profileRepositoryProvider).preferences())
          .alarmSoundUri,
    );
    await engine.silenceAlerts(widget.day, widget.slot);
    if (mounted) setState(() => _ringing = true);
  }

  @override
  void dispose() {
    if (_ringing) AlarmWindow.stopRinging();
    _custom.dispose();
    super.dispose();
  }

  Future<void> _run(
    Future<ActionOutcome> Function(ReminderEngine e) f,
    String okMessage,
  ) async {
    setState(() => _busy = true);
    final r = await f(ref.read(reminderEngineProvider));
    await ref.read(appCoordinatorProvider).afterLocalChange();
    if (!mounted) return;
    context.toast(
      r == ActionOutcome.alreadyHandled
          ? context.l10n.reminderAlreadyHandled
          : okMessage,
    );
    // If the alarm opened this screen over the lock screen, hand the screen
    // back to the lock screen now that the alarm is answered.
    await AlarmWindow.release();
    if (!mounted) return;
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final hs = ref.watch(hydrationSettingsProvider).value;
    final schedule = ref.watch(scheduleProvider).value;
    final events = ref.watch(dayEventsProvider(widget.day)).value ?? const [];
    final matches = events.where((e) => e.slotMinute == widget.slot);
    final status = matches.isEmpty
        ? ReminderStatus.pending
        : ReminderStatus.parse(matches.first.status);
    final amount = _amount ?? hs?.reminderAmountMl ?? 250;
    final snoozeMin = schedule?.snoozeMinutes ?? 10;
    final closed =
        status == ReminderStatus.done || status == ReminderStatus.skipped;

    if (widget.alarm && !closed && status.isOpen && !_detailed) {
      return AlarmRingView(
        title: l.alarmTitle,
        subtitle: l.alarmSubtitle(
          Fmt.ml(amount),
          Fmt.minute(context, widget.slot),
        ),
        primaryLabel: l.doneWithAmount(Fmt.ml(amount)),
        primaryIcon: Icons.check_circle,
        busy: _busy,
        onPrimary: () => _run(
          (e) => e.markDone(widget.day, widget.slot, amountMl: amount),
          l.addedAmount(Fmt.ml(amount)),
        ),
        secondaryLabel: l.snoozeMinutes(snoozeMin),
        onSecondary: () => _run(
          (e) => e.snooze(widget.day, widget.slot),
          l.snoozedFor(snoozeMin),
        ),
        footer: TextButton(
          style: TextButton.styleFrom(foregroundColor: Colors.white70),
          onPressed: () => setState(() => _detailed = true),
          child: Text(l.changeAmount),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.reminderTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(
            _ringing ? Icons.alarm : Icons.water_drop,
            size: 72,
            color: AppColors.waterBlue,
          ),
          const SizedBox(height: 12),
          Text(
            l.reminderFor(
              Fmt.minute(context, widget.slot),
              Fmt.date(context, DayKey.parse(widget.day)),
            ),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(_statusLabel(context, status), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          if (!closed) ...[
            Text(
              l.howMuchDidYouDrink,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final a in const [100, 150, 200, 250, 300, 500])
                  ChoiceChip(
                    label: Text('$a ml'),
                    selected: amount == a,
                    onSelected: (_) => setState(() {
                      _amount = a;
                      _custom.clear();
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _custom,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l.customAmount,
                suffixText: 'ml',
              ),
              onChanged: (v) => setState(() => _amount = int.tryParse(v)),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _busy || amount < 1 || amount > 5000
                  ? null
                  : () => _run(
                      (e) =>
                          e.markDone(widget.day, widget.slot, amountMl: amount),
                      l.addedAmount(Fmt.ml(amount)),
                    ),
              icon: const Icon(Icons.check),
              label: Text(l.doneWithAmount(Fmt.ml(amount))),
            ),
            const SizedBox(height: 8),
            if (status.isOpen)
              OutlinedButton.icon(
                onPressed: _busy
                    ? null
                    : () => _run(
                        (e) => e.snooze(widget.day, widget.slot),
                        l.snoozedFor(snoozeMin),
                      ),
                icon: const Icon(Icons.snooze),
                label: Text(l.snoozeMinutes(snoozeMin)),
              ),
            const SizedBox(height: 16),
            Text(
              l.alarmUntilDone,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ] else
            FilledButton(onPressed: () => context.pop(), child: Text(l.close)),
        ],
      ),
    );
  }
}

String _statusLabel(BuildContext context, ReminderStatus s) {
  final l = context.l10n;
  return switch (s) {
    ReminderStatus.pending => l.statusPending,
    ReminderStatus.snoozed => l.statusSnoozed,
    ReminderStatus.done => l.statusDone,
    ReminderStatus.skipped => l.statusSkipped,
    ReminderStatus.missed => l.statusMissed,
    ReminderStatus.goalReached => l.statusGoalReached,
  };
}

String reminderStatusLabel(BuildContext context, String code) =>
    _statusLabel(context, ReminderStatus.parse(code));
