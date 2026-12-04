import 'package:material_ui/material_ui.dart';

import '../../../core/config/env.dart';
import '../../../shared/widgets/common.dart';

enum LegalKind { privacy, terms }

/// In-app Privacy Policy and Terms. The owner should review this text with a
/// legal advisor before publishing, and host the same text at
/// PRIVACY_POLICY_URL for the store listings.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.kind});
  final LegalKind kind;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final privacy = kind == LegalKind.privacy;
    final sections = privacy
        ? [
            (l.ppCollectTitle, l.ppCollectBody),
            (l.ppUseTitle, l.ppUseBody),
            (l.ppStorageTitle, l.ppStorageBody),
            (l.ppSharingTitle, l.ppSharingBody),
            (l.ppRightsTitle, l.ppRightsBody),
            (l.ppMedicalTitle, l.ppMedicalBody),
            (l.ppStatsTitle, l.ppStatsBody),
            (l.ppUpdatesTitle, l.ppUpdatesBody),
            (l.ppChildrenTitle, l.ppChildrenBody),
          ]
        : [
            (l.tcUseTitle, l.tcUseBody),
            (l.tcMedicalTitle, l.tcMedicalBody),
            (l.tcAccountTitle, l.tcAccountBody),
            (l.tcLiabilityTitle, l.tcLiabilityBody),
            (l.tcChangesTitle, l.tcChangesBody),
          ];
    return Scaffold(
      appBar: AppBar(title: Text(privacy ? l.privacyPolicy : l.terms)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l.legalUpdated('2026-12-04'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          Text(l.legalProvider),
          for (final (t, b) in sections) ...[
            const SizedBox(height: 16),
            Text(
              t,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(b),
          ],
          if (Env.supportEmail.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(l.contactUs(Env.supportEmail)),
          ],
        ],
      ),
    );
  }
}
