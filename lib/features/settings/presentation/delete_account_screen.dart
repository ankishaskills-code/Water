import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import '../../../routing/app_router.dart';
import '../../../services/sync/supabase_remote_store.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

/// Deletes the cloud account (if signed in) through the
/// `delete_my_account()` RPC, then erases all local data and notifications.
class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});
  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  final _confirm = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _delete({required bool cloud}) async {
    final l = context.l10n;
    setState(() => _busy = true);
    try {
      if (cloud) {
        // Fails (and nothing local is erased) if offline — the user is told.
        await SupabaseRemoteStore(Supabase.instance.client).deleteAccount();
        await Supabase.instance.client.auth.signOut();
      }
      await ref.read(reminderEngineProvider).cancelAll();
      final db = ref.read(databaseProvider);
      await db.wipe();
      await ref.read(profileRepositoryProvider).ensureProfile();
      ref.read(refreshTickProvider.notifier).bump();
      if (!mounted) return;
      context.toast(cloud ? l.accountDeleted : l.dataErased);
      context.go(Routes.onboarding);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        context.toast('${l.deleteFailed}: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final user = ref.watch(authUserProvider).value;
    final cloud = user != null;
    final word = l.deleteConfirmWord;
    return Scaffold(
      appBar: AppBar(title: Text(cloud ? l.deleteAccount : l.eraseAllData)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(cloud ? l.deleteAccountExplain : l.eraseExplain),
          const SizedBox(height: 12),
          Text(l.exportFirstHint, style: Theme.of(context).textTheme.bodySmall),
          TextButton(
            onPressed: () => context.push(Routes.export),
            child: Text(l.exportData),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _confirm,
            decoration: InputDecoration(labelText: l.typeToConfirm(word)),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 20),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed:
                _busy ||
                    _confirm.text.trim().toUpperCase() != word.toUpperCase()
                ? null
                : () => _delete(cloud: cloud),
            child: _busy
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(cloud ? l.deleteAccount : l.eraseAllData),
          ),
        ],
      ),
    );
  }
}
