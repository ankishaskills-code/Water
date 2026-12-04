import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../services/update/update_service.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

/// Opens the release APK (or page) in the browser / download manager.
Future<void> openRelease(BuildContext context, ReleaseInfo r) async {
  final ok = await launchUrl(
    Uri.parse(r.downloadUrl),
    mode: LaunchMode.externalApplication,
  );
  if (!ok && context.mounted) context.toast(context.l10n.couldNotOpenLink);
}

/// "Update available" card on the dashboard. Hidden when there is none.
class UpdateBanner extends ConsumerWidget {
  const UpdateBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = ref.watch(availableUpdateProvider);
    if (r == null) return const SizedBox.shrink();
    final l = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.system_update, color: scheme.onPrimaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.updateAvailableTitle(r.version),
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(color: scheme.onPrimaryContainer),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              l.updateAvailableBody,
              style: TextStyle(color: scheme.onPrimaryContainer),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () async {
                    await ref.read(updateServiceProvider)?.skip(r.version);
                    ref.read(availableUpdateProvider.notifier).set(null);
                  },
                  child: Text(l.later),
                ),
                FilledButton.icon(
                  icon: const Icon(Icons.download),
                  label: Text(l.download),
                  onPressed: () => openRelease(context, r),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
