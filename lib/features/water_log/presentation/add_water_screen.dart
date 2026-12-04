import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../database/app_database.dart';
import '../../../services/app_coordinator.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../application/water_actions.dart';

/// Add a custom / historical entry, or edit an existing one (`editLogId`).
class AddWaterScreen extends ConsumerStatefulWidget {
  const AddWaterScreen({super.key, this.editLogId, this.initialAmount});
  final String? editLogId;
  final int? initialAmount;

  @override
  ConsumerState<AddWaterScreen> createState() => _AddWaterScreenState();
}

class _AddWaterScreenState extends ConsumerState<AddWaterScreen> {
  final _amount = TextEditingController();
  final _note = TextEditingController();
  DateTime _at = DateTime.now();
  String? _containerId;
  WaterLogRow? _editing;
  bool _loading = true;
  bool _saving = false;

  bool get _isEdit => widget.editLogId != null;

  @override
  void initState() {
    super.initState();
    _amount.text = '${widget.initialAmount ?? 250}';
    _load();
  }

  Future<void> _load() async {
    if (_isEdit) {
      final db = ref.read(databaseProvider);
      final row = await (db.select(
        db.waterLogs,
      )..where((t) => t.id.equals(widget.editLogId!))).getSingleOrNull();
      if (row != null) {
        _editing = row;
        _amount.text = '${row.amountMl}';
        _note.text = row.note ?? '';
        _at = row.loggedAt.toLocal();
        _containerId = row.containerId;
      }
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _at,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (d != null) {
      setState(
        () => _at = DateTime(d.year, d.month, d.day, _at.hour, _at.minute),
      );
    }
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_at),
    );
    if (t != null) {
      setState(
        () => _at = DateTime(_at.year, _at.month, _at.day, t.hour, t.minute),
      );
    }
  }

  Future<void> _save() async {
    final l = context.l10n;
    final ml = int.tryParse(_amount.text);
    if (ml == null || ml < 1 || ml > 5000) {
      context.toast(l.amountRangeError);
      return;
    }
    if (_at.isAfter(DateTime.now().add(const Duration(minutes: 1)))) {
      context.toast(l.futureTimeError);
      return;
    }
    setState(() => _saving = true);
    var ok = true;
    if (_editing != null) {
      await ref
          .read(waterLogRepositoryProvider)
          .update(_editing!.id, amountMl: ml, at: _at, note: _note.text);
      await ref.read(appCoordinatorProvider).afterLocalChange();
    } else {
      final isNow = DateTime.now().difference(_at).inMinutes.abs() < 2;
      ok = await WaterActions(ref).add(
        context,
        amountMl: ml,
        source: isNow
            ? (_containerId != null ? 'container' : 'custom')
            : 'historical',
        containerId: _containerId,
        at: isNow ? null : _at,
        note: _note.text,
      );
    }
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) context.pop();
  }

  Future<void> _delete() async {
    final l = context.l10n;
    final yes = await confirm(
      context,
      title: l.deleteEntry,
      message: l.deleteEntryMessage(Fmt.ml(_editing!.amountMl)),
      confirmLabel: l.delete,
      destructive: true,
    );
    if (!yes || !mounted) return;
    await WaterActions(ref).delete(context, _editing!.id);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final containers = ref.watch(containersProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? l.editEntry : l.addWater),
        actions: [
          if (_editing != null)
            IconButton(
              tooltip: l.delete,
              onPressed: _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  controller: _amount,
                  autofocus: !_isEdit,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                  decoration: InputDecoration(
                    labelText: l.amount,
                    suffixText: 'ml',
                  ),
                  onChanged: (_) => setState(() => _containerId = null),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final a in const [100, 150, 200, 250, 300, 500])
                      ChoiceChip(
                        label: Text('$a ml'),
                        selected: _amount.text == '$a' && _containerId == null,
                        onSelected: (_) => setState(() {
                          _amount.text = '$a';
                          _containerId = null;
                        }),
                      ),
                  ],
                ),
                if (containers.isNotEmpty) ...[
                  SectionTitle(l.glassesAndBottles),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in containers)
                        ChoiceChip(
                          avatar: Icon(
                            c.kind == 'bottle'
                                ? Icons.water
                                : Icons.local_drink,
                            size: 18,
                          ),
                          label: Text('${c.name} · ${Fmt.ml(c.volumeMl)}'),
                          selected: _containerId == c.id,
                          onSelected: (_) => setState(() {
                            _containerId = c.id;
                            _amount.text = '${c.volumeMl}';
                          }),
                        ),
                    ],
                  ),
                ],
                SectionTitle(l.whenLabel),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.calendar_today_outlined),
                        title: Text(Fmt.date(context, _at)),
                        onTap: _pickDate,
                      ),
                      ListTile(
                        leading: const Icon(Icons.schedule),
                        title: Text(Fmt.time(context, _at)),
                        onTap: _pickTime,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _note,
                  maxLength: 200,
                  decoration: InputDecoration(labelText: l.noteOptional),
                ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: Text(_isEdit ? l.saveChanges : l.addWater),
                ),
              ],
            ),
    );
  }
}
