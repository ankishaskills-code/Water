import 'package:material_ui/material_ui.dart';

import '../../../../services/reminder/reminder_models.dart';
import '../../../../shared/widgets/common.dart';

/// Editor for a [ReminderConfig]. Used by onboarding (compact) and by the
/// Reminder Settings screen (full).
class ScheduleFields extends StatelessWidget {
  const ScheduleFields({
    super.key,
    required this.config,
    required this.onChanged,
    this.compact = false,
  });

  final ReminderConfig config;
  final ValueChanged<ReminderConfig> onChanged;
  final bool compact;

  static const intervals = [15, 30, 45, 60, 90, 120, 180];
  static const repeatIntervals = [5, 10, 15, 20, 30];
  static const snoozes = [5, 10, 15, 20, 30, 60];

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = config;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _timeTile(
          context,
          Icons.wb_sunny_outlined,
          l.wakeUpTime,
          c.startMinute,
          (m) => onChanged(c.copyWith(startMinute: m)),
        ),
        _timeTile(
          context,
          Icons.bedtime_outlined,
          l.sleepTime,
          c.endMinute,
          (m) => onChanged(c.copyWith(endMinute: m)),
        ),
        if (c.endMinute <= c.startMinute)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              l.endBeforeStart,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        _dropdown<int>(
          context,
          Icons.timer_outlined,
          l.reminderInterval,
          c.intervalMinutes,
          intervals,
          (v) => l.everyMinutes(v),
          (v) => onChanged(c.copyWith(intervalMinutes: v)),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.repeat),
          title: Text(l.repeatUntilDone),
          subtitle: Text(l.repeatUntilDoneHelp),
          value: c.repeatUntilDone,
          onChanged: (v) => onChanged(c.copyWith(repeatUntilDone: v)),
        ),
        if (c.repeatUntilDone) ...[
          _dropdown<int>(
            context,
            Icons.update,
            l.repeatEvery,
            c.repeatIntervalMinutes,
            repeatIntervals,
            (v) => l.minutesShort(v),
            (v) => onChanged(c.copyWith(repeatIntervalMinutes: v)),
          ),
          _dropdown<int>(
            context,
            Icons.format_list_numbered,
            l.maxRepeats,
            c.maxRepeatCount,
            const [1, 2, 3, 4, 5, 6, 8, 10],
            (v) => '$v',
            (v) => onChanged(c.copyWith(maxRepeatCount: v)),
          ),
        ],
        _dropdown<int>(
          context,
          Icons.snooze,
          l.snoozeDuration,
          c.snoozeMinutes,
          snoozes,
          (v) => l.minutesShort(v),
          (v) => onChanged(c.copyWith(snoozeMinutes: v)),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.do_not_disturb_on_outlined),
          title: Text(l.quietHours),
          subtitle: Text(
            c.quietEnabled
                ? '${Fmt.minute(context, c.quietStartMinute)} – ${Fmt.minute(context, c.quietEndMinute)}'
                : l.quietHoursHelp,
          ),
          value: c.quietEnabled,
          onChanged: (v) => onChanged(c.copyWith(quietEnabled: v)),
        ),
        if (c.quietEnabled) ...[
          _timeTile(
            context,
            Icons.arrow_right,
            l.quietFrom,
            c.quietStartMinute,
            (m) => onChanged(c.copyWith(quietStartMinute: m)),
            indent: true,
          ),
          _timeTile(
            context,
            Icons.arrow_right,
            l.quietTo,
            c.quietEndMinute,
            (m) => onChanged(c.copyWith(quietEndMinute: m)),
            indent: true,
          ),
        ],
        if (!compact) ...[
          const Divider(height: 24),
          ListTile(
            leading: const Icon(Icons.weekend_outlined),
            title: Text(l.weekendSchedule),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SegmentedButton<WeekendMode>(
              segments: [
                ButtonSegment(
                  value: WeekendMode.same,
                  label: Text(l.weekendSame),
                ),
                ButtonSegment(
                  value: WeekendMode.custom,
                  label: Text(l.weekendCustom),
                ),
                ButtonSegment(
                  value: WeekendMode.off,
                  label: Text(l.weekendOff),
                ),
              ],
              selected: {c.weekendMode},
              onSelectionChanged: (s) =>
                  onChanged(c.copyWith(weekendMode: s.first)),
            ),
          ),
          if (c.weekendMode != WeekendMode.same) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 6,
                children: [
                  for (var d = 1; d <= 7; d++)
                    FilterChip(
                      label: Text(
                        Fmt.shortDay(context, DateTime(2026, 11, 30 + d - 1)),
                      ),
                      selected: c.weekendDays.contains(d),
                      onSelected: (sel) {
                        final days = {...c.weekendDays};
                        sel ? days.add(d) : days.remove(d);
                        onChanged(c.copyWith(weekendDays: days));
                      },
                    ),
                ],
              ),
            ),
          ],
          if (c.weekendMode == WeekendMode.custom) ...[
            _timeTile(
              context,
              Icons.wb_sunny_outlined,
              l.weekendStart,
              c.weekendStartMinute,
              (m) => onChanged(c.copyWith(weekendStartMinute: m)),
            ),
            _timeTile(
              context,
              Icons.bedtime_outlined,
              l.weekendEnd,
              c.weekendEndMinute,
              (m) => onChanged(c.copyWith(weekendEndMinute: m)),
            ),
          ],
        ],
      ],
    );
  }

  Widget _timeTile(
    BuildContext context,
    IconData icon,
    String label,
    int minute,
    ValueChanged<int> onPick, {
    bool indent = false,
  }) => ListTile(
    contentPadding: EdgeInsets.only(left: indent ? 40 : 16, right: 16),
    leading: Icon(icon),
    title: Text(label),
    trailing: Text(
      Fmt.minute(context, minute),
      style: const TextStyle(fontWeight: FontWeight.w600),
    ),
    onTap: () async {
      final m = await pickMinute(context, minute);
      if (m != null) onPick(m);
    },
  );

  Widget _dropdown<T>(
    BuildContext context,
    IconData icon,
    String label,
    T value,
    List<T> options,
    String Function(T) text,
    ValueChanged<T> on,
  ) {
    final opts = options.contains(value) ? options : [...options, value];
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: DropdownButton<T>(
        value: value,
        underline: const SizedBox.shrink(),
        items: [
          for (final o in opts)
            DropdownMenuItem(value: o, child: Text(text(o))),
        ],
        onChanged: (v) {
          if (v != null) on(v);
        },
      ),
    );
  }
}
