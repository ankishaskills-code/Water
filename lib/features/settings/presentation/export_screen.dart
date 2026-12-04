import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/utils/date_utils.dart';
import '../../../services/export/csv_export_service.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

enum _Range { all, last30, thisMonth }

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key});
  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  _Range _range = _Range.all;
  bool _logs = true, _summaries = true, _reminders = true;
  bool _busy = false;

  (String?, String?) _bounds() {
    final today = DayKey.of(DateTime.now());
    return switch (_range) {
      _Range.all => (null, null),
      _Range.last30 => (DayKey.addDays(today, -29), today),
      _Range.thisMonth => (DayKey.monthStart(today), today),
    };
  }

  Future<void> _export() async {
    final l = context.l10n;
    if (!_logs && !_summaries && !_reminders) {
      context.toast(l.exportPickOne);
      return;
    }
    setState(() => _busy = true);
    try {
      final svc = CsvExportService(ref.read(databaseProvider));
      final (from, to) = _bounds();
      final dir = await getTemporaryDirectory();
      final stamp = DayKey.of(DateTime.now());
      final files = <XFile>[];
      Future<void> write(String name, Future<String> data) async {
        final f = File(p.join(dir.path, 'hydratrack_${name}_$stamp.csv'));
        await f.writeAsString(await data);
        files.add(XFile(f.path, mimeType: 'text/csv'));
      }

      if (_logs) await write('water_logs', svc.waterLogs(from: from, to: to));
      if (_summaries) {
        await write('daily_summaries', svc.dailySummaries(from: from, to: to));
      }
      if (_reminders) {
        await write('reminders', svc.reminderEvents(from: from, to: to));
      }
      await SharePlus.instance.share(
        ShareParams(files: files, subject: 'Water Reminder export'),
      );
    } catch (e) {
      if (mounted) context.toast('${l.exportFailed}: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.exportData)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l.exportIntro),
          SectionTitle(l.dateRange),
          SegmentedButton<_Range>(
            segments: [
              ButtonSegment(value: _Range.all, label: Text(l.rangeAll)),
              ButtonSegment(value: _Range.last30, label: Text(l.rangeLast30)),
              ButtonSegment(
                value: _Range.thisMonth,
                label: Text(l.rangeThisMonth),
              ),
            ],
            selected: {_range},
            onSelectionChanged: (s) => setState(() => _range = s.first),
          ),
          SectionTitle(l.include),
          Card(
            child: Column(
              children: [
                CheckboxListTile(
                  value: _logs,
                  title: Text(l.waterEntries),
                  onChanged: (v) => setState(() => _logs = v!),
                ),
                CheckboxListTile(
                  value: _summaries,
                  title: Text(l.dailyTotals),
                  onChanged: (v) => setState(() => _summaries = v!),
                ),
                CheckboxListTile(
                  value: _reminders,
                  title: Text(l.reminderHistory),
                  onChanged: (v) => setState(() => _reminders = v!),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _busy ? null : _export,
            icon: const Icon(Icons.ios_share),
            label: Text(l.exportCsv),
          ),
        ],
      ),
    );
  }
}
