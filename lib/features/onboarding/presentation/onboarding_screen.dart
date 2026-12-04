import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/env.dart';
import '../../../core/theme/app_theme.dart';
import '../../../database/app_database.dart';
import '../../../l10n/app_localizations.dart';
import '../../../notifications/local_notification_gateway.dart';
import '../../../routing/app_router.dart';
import '../../../services/app_coordinator.dart';
import '../../../services/reminder/reminder_models.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../../reminders/presentation/widgets/schedule_fields.dart';

/// Welcome → About you (optional) → Daily target → Reminder schedule →
/// Notifications. Every step except the target can be skipped; skipping all
/// of it starts guest mode with safe defaults.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _page = PageController();
  int _index = 0;
  static const _pages = 5;

  // About you
  final _name = TextEditingController();
  final _age = TextEditingController();
  final _weight = TextEditingController();
  final _country = TextEditingController();
  String? _tz;

  // Target
  int _target = 2000;
  bool _doctor = false;
  final _doctorNote = TextEditingController();
  final _customTarget = TextEditingController(text: '2000');

  // Schedule
  ReminderConfig _config = const ReminderConfig();

  bool _saving = false;
  bool _shareStats = true;

  @override
  void initState() {
    super.initState();
    _tz = ref.read(notificationGatewayProvider).timeZoneName;
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _age,
      _weight,
      _country,
      _doctorNote,
      _customTarget,
    ]) {
      c.dispose();
    }
    _page.dispose();
    super.dispose();
  }

  void _next() {
    if (_index < _pages - 1) {
      _page.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _finish({bool requestPermission = false}) async {
    if (_saving) return;
    final error = _config.validate();
    if (error != null) {
      context.toast(context.l10n.scheduleInvalid);
      _page.jumpToPage(3);
      return;
    }
    setState(() => _saving = true);
    final repo = ref.read(profileRepositoryProvider);
    await repo.updateProfile(
      displayName: _name.text,
      age: int.tryParse(_age.text),
      weightKg: double.tryParse(_weight.text.replaceAll(',', '.')),
      country: _country.text,
      timeZone: _tz,
    );
    await repo.setTarget(
      _target,
      source: _doctor ? 'doctor' : 'manual',
      doctorNote: _doctorNote.text,
    );
    await repo.saveSchedule(scheduleCompanion(_config));
    if (!_shareStats) {
      await ref.read(usageStatsServiceProvider).setEnabled(false);
    }
    await repo.completeOnboarding();
    if (requestPermission) {
      final gw = ref.read(notificationGatewayProvider);
      if (gw is LocalNotificationGateway) {
        await gw.requestPermission();
      }
    }
    await ref.read(appCoordinatorProvider).afterLocalChange();
    if (mounted) context.go(Routes.home);
  }

  Future<void> _skipAll() async {
    setState(() => _saving = true);
    await ref.read(profileRepositoryProvider).completeOnboarding();
    await ref.read(appCoordinatorProvider).afterLocalChange();
    if (mounted) context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: _index > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => _page.previousPage(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                ),
              )
            : null,
        actions: [
          if (_index > 0 && _index < _pages - 1)
            TextButton(onPressed: _next, child: Text(l.skip)),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_index + 1) / _pages,
              minHeight: 3,
              backgroundColor: Colors.transparent,
            ),
            Expanded(
              child: PageView(
                controller: _page,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _index = i),
                children: [
                  _welcome(l),
                  _aboutYou(l),
                  _targetPage(l),
                  _schedulePage(l),
                  _notificationsPage(l),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _scroll(List<Widget> children, {Widget? bottom}) => Column(
    children: [
      Expanded(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
          children: children,
        ),
      ),
      if (bottom != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: bottom,
        ),
    ],
  );

  Widget _heading(String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 8),
      Text(
        subtitle,
        style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
      ),
      const SizedBox(height: 24),
    ],
  );

  Widget _welcome(AppLocalizations l) {
    return _scroll(
      [
        const SizedBox(height: 24),
        Center(
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.waterBlue,
              borderRadius: BorderRadius.circular(32),
            ),
            padding: const EdgeInsets.all(16),
            child: Image.asset('assets/branding/icon_foreground.png'),
          ),
        ),
        const SizedBox(height: 28),
        Text(
          'Water Reminder',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Text(l.tagline, textAlign: TextAlign.center),
        const SizedBox(height: 6),
        Text(
          l.developedBy,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.waterBlue,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 26),
        _feature(
          Icons.notifications_active_outlined,
          l.featureReminderTitle,
          l.featureReminderBody,
        ),
        _feature(
          Icons.cloud_off_outlined,
          l.featureOfflineTitle,
          l.featureOfflineBody,
        ),
        _feature(
          Icons.lock_outline,
          l.featurePrivacyTitle,
          l.featurePrivacyBody,
        ),
      ],
      bottom: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: FilledButton(onPressed: _next, child: Text(l.getStarted)),
          ),
          const SizedBox(height: 8),
          if (Env.isCloudConfigured)
            TextButton(
              onPressed: () => context.push(Routes.auth),
              child: Text(l.haveAccountSignIn),
            ),
          TextButton(
            onPressed: _saving ? null : _skipAll,
            child: Text(l.continueAsGuest),
          ),
        ],
      ),
    );
  }

  Widget _feature(IconData icon, String title, String body) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.waterBlue),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              Text(
                body,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _aboutYou(AppLocalizations l) => _scroll([
    _heading(l.aboutYouTitle, l.aboutYouSubtitle),
    TextField(
      controller: _name,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(labelText: l.fieldName),
    ),
    const SizedBox(height: 12),
    Row(
      children: [
        Expanded(
          child: TextField(
            controller: _age,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(labelText: l.fieldAge),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: _weight,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.fieldWeightKg),
          ),
        ),
      ],
    ),
    const SizedBox(height: 12),
    TextField(
      controller: _country,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(labelText: l.fieldCountry),
    ),
    const SizedBox(height: 12),
    InputDecorator(
      decoration: InputDecoration(labelText: l.fieldTimeZone),
      child: Text(_tz ?? '—'),
    ),
    const SizedBox(height: 8),
    Text(l.optionalInfoNote, style: Theme.of(context).textTheme.bodySmall),
  ], bottom: _continueButton(l));

  Widget _continueButton(AppLocalizations l) => SizedBox(
    width: double.infinity,
    child: FilledButton(onPressed: _next, child: Text(l.continueLabel)),
  );

  Widget _targetPage(AppLocalizations l) {
    const presets = [1500, 2000, 2500, 3000];
    return _scroll(
      [
        _heading(l.targetTitle, l.targetSubtitle),
        SegmentedButton<bool>(
          segments: [
            ButtonSegment(value: false, label: Text(l.targetMine)),
            ButtonSegment(value: true, label: Text(l.targetDoctor)),
          ],
          selected: {_doctor},
          onSelectionChanged: (s) => setState(() => _doctor = s.first),
        ),
        const SizedBox(height: 20),
        if (!_doctor)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in presets)
                ChoiceChip(
                  label: Text(Fmt.ml(p)),
                  selected: _target == p,
                  onSelected: (_) => setState(() {
                    _target = p;
                    _customTarget.text = '$p';
                  }),
                ),
            ],
          ),
        const SizedBox(height: 16),
        TextField(
          controller: _customTarget,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: _doctor ? l.prescribedAmountMl : l.customTargetMl,
            suffixText: 'ml',
          ),
          onChanged: (v) {
            final n = int.tryParse(v);
            if (n != null) setState(() => _target = n);
          },
        ),
        if (_doctor) ...[
          const SizedBox(height: 12),
          TextField(
            controller: _doctorNote,
            decoration: InputDecoration(labelText: l.doctorNoteOptional),
          ),
          const SizedBox(height: 12),
          Text(
            l.doctorTargetNote,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
        const SizedBox(height: 16),
        Text(l.noMedicalAdvice, style: Theme.of(context).textTheme.bodySmall),
      ],
      bottom: SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: () {
            if (_target < 250 || _target > 10000) {
              context.toast(l.targetRangeError);
              return;
            }
            _next();
          },
          child: Text(l.continueLabel),
        ),
      ),
    );
  }

  Widget _schedulePage(AppLocalizations l) => _scroll([
    _heading(l.scheduleTitle, l.scheduleSubtitle),
    ScheduleFields(
      config: _config,
      compact: true,
      onChanged: (c) => setState(() => _config = c),
    ),
  ], bottom: _continueButton(l));

  Widget _notificationsPage(AppLocalizations l) => _scroll(
    [
      _heading(l.notificationsTitle, l.notificationsSubtitle),
      const Icon(
        Icons.notifications_active,
        size: 96,
        color: AppColors.skyBlue,
      ),
      const SizedBox(height: 16),
      Text(l.notificationsExplain),
      if (ref.watch(cloudEnabledProvider)) ...[
        const SizedBox(height: 16),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.usageStatsTitle),
          subtitle: Text(l.usageStatsBody),
          value: _shareStats,
          onChanged: (v) => setState(() => _shareStats = v),
        ),
      ],
    ],
    bottom: Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _saving ? null : () => _finish(requestPermission: true),
            child: Text(l.allowNotifications),
          ),
        ),
        TextButton(
          onPressed: _saving ? null : () => _finish(),
          child: Text(l.notNow),
        ),
      ],
    ),
  );
}

/// Converts a [ReminderConfig] into a DB update.
ReminderSchedulesCompanion scheduleCompanion(ReminderConfig c) =>
    ReminderSchedulesCompanion(
      enabled: Value(c.enabled),
      startMinute: Value(c.startMinute),
      endMinute: Value(c.endMinute),
      intervalMinutes: Value(c.intervalMinutes),
      repeatUntilDone: Value(c.repeatUntilDone),
      repeatIntervalMinutes: Value(c.repeatIntervalMinutes),
      maxRepeatCount: Value(c.maxRepeatCount),
      snoozeMinutes: Value(c.snoozeMinutes),
      quietEnabled: Value(c.quietEnabled),
      quietStartMinute: Value(c.quietStartMinute),
      quietEndMinute: Value(c.quietEndMinute),
      weekendMode: Value(c.weekendMode.name),
      weekendStartMinute: Value(c.weekendStartMinute),
      weekendEndMinute: Value(c.weekendEndMinute),
      weekendDays: Value((c.weekendDays.toList()..sort()).join(',')),
    );
