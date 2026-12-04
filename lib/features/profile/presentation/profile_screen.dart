import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../services/app_coordinator.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});
  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _name = TextEditingController();
  final _age = TextEditingController();
  final _weight = TextEditingController();
  final _country = TextEditingController();
  final _target = TextEditingController();
  final _doctorNote = TextEditingController();
  bool _doctor = false;
  String? _tz;
  bool _loaded = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(profileRepositoryProvider);
    final p = await repo.currentProfile();
    final hs = await repo.hydrationSettings();
    if (!mounted || p == null) return;
    setState(() {
      _name.text = p.displayName ?? '';
      _age.text = p.age?.toString() ?? '';
      _weight.text = p.weightKg?.toString() ?? '';
      _country.text = p.country ?? '';
      _tz = p.timeZone;
      _target.text = '${hs.dailyTargetMl}';
      _doctor = hs.targetSource == 'doctor';
      _doctorNote.text = hs.doctorNote ?? '';
      _loaded = true;
    });
  }

  @override
  void dispose() {
    for (final c in [_name, _age, _weight, _country, _target, _doctorNote]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final target = int.tryParse(_target.text);
    if (target == null || target < 250 || target > 10000) {
      context.toast(l.targetRangeError);
      return;
    }
    final age = _age.text.isEmpty ? null : int.tryParse(_age.text);
    if (age != null && (age < 1 || age > 120)) {
      context.toast(l.ageRangeError);
      return;
    }
    setState(() => _saving = true);
    final repo = ref.read(profileRepositoryProvider);
    await repo.updateProfile(
      displayName: _name.text,
      age: age,
      weightKg: double.tryParse(_weight.text.replaceAll(',', '.')),
      country: _country.text,
      timeZone: _tz,
    );
    await repo.setTarget(
      target,
      source: _doctor ? 'doctor' : 'manual',
      doctorNote: _doctorNote.text,
    );
    final today = ref.read(todayProvider).value;
    final pid = await repo.requireProfileId();
    if (today != null) {
      await ref
          .read(waterLogRepositoryProvider)
          .summaries
          .recompute(pid, today);
    }
    await ref.read(appCoordinatorProvider).afterLocalChange();
    if (!mounted) return;
    context.toast(l.saved);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.profile)),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SectionTitle(l.dailyTarget),
                SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(value: false, label: Text(l.targetMine)),
                    ButtonSegment(value: true, label: Text(l.targetDoctor)),
                  ],
                  selected: {_doctor},
                  onSelectionChanged: (s) => setState(() => _doctor = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _target,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: _doctor
                        ? l.prescribedAmountMl
                        : l.customTargetMl,
                    suffixText: 'ml',
                  ),
                ),
                if (_doctor) ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: _doctorNote,
                    decoration: InputDecoration(
                      labelText: l.doctorNoteOptional,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.doctorTargetNote,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  l.targetChangeNote,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SectionTitle(l.aboutYouTitle),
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
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(labelText: l.fieldAge),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _weight,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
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
                Text(
                  l.optionalInfoNote,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: Text(l.save),
                ),
              ],
            ),
    );
  }
}
