import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import '../../../database/app_database.dart';
import '../../../routing/app_router.dart';
import '../../../services/app_coordinator.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import '../../update/presentation/update_banner.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _savePrefs(WidgetRef ref, UserPreferencesCompanion c) async {
    await ref.read(profileRepositoryProvider).savePreferences(c);
    // Language affects notification text → re-plan.
    await ref.read(appCoordinatorProvider).afterLocalChange();
  }

  Future<void> _checkForUpdates(
    BuildContext context,
    WidgetRef ref,
    String version,
  ) async {
    final l = context.l10n;
    try {
      final r = await ref
          .read(updateServiceProvider)!
          .check(version, force: true);
      ref.read(availableUpdateProvider.notifier).set(r);
      if (!context.mounted) return;
      if (r == null) {
        context.toast(l.upToDate);
      } else {
        await openRelease(context, r);
      }
    } catch (_) {
      if (context.mounted) context.toast(l.updateCheckFailed);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final prefs = ref.watch(preferencesProvider).value;
    final hs = ref.watch(hydrationSettingsProvider).value;
    final cloud = ref.watch(cloudEnabledProvider);
    final user = ref.watch(authUserProvider).value;
    final pending = ref.watch(pendingSyncCountProvider).value ?? 0;
    final updates = ref.watch(updateServiceProvider);
    final version = ref.watch(appInfoProvider).value?.version;

    return Scaffold(
      appBar: AppBar(title: Text(l.navSettings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          SectionTitle(l.account),
          Card(
            child: Column(
              children: [
                if (!cloud)
                  ListTile(
                    leading: const Icon(Icons.cloud_off_outlined),
                    title: Text(l.guestMode),
                    subtitle: Text(l.cloudNotConfigured),
                  )
                else if (user == null) ...[
                  ListTile(
                    leading: const Icon(Icons.person_outline),
                    title: Text(l.guestMode),
                    subtitle: Text(l.guestModeHelp),
                  ),
                  ListTile(
                    leading: const Icon(Icons.login),
                    title: Text(l.signInOrCreate),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(Routes.auth),
                  ),
                ] else ...[
                  ListTile(
                    leading: const Icon(Icons.verified_user_outlined),
                    title: Text(user.email ?? l.signedIn),
                    subtitle: Text(
                      pending == 0 ? l.allSynced : l.pendingChanges(pending),
                    ),
                    trailing: IconButton(
                      tooltip: l.syncNow,
                      icon: const Icon(Icons.sync),
                      onPressed: () async {
                        final r = await ref
                            .read(appCoordinatorProvider)
                            .syncCloud();
                        if (context.mounted) {
                          context.toast(
                            r == null
                                ? l.syncOffline
                                : l.syncDone(r.pushed, r.pulled),
                          );
                        }
                      },
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: Text(l.signOut),
                    subtitle: Text(l.signOutHelp),
                    onTap: () async {
                      final yes = await confirm(
                        context,
                        title: l.signOut,
                        message: l.signOutHelp,
                        confirmLabel: l.signOut,
                      );
                      if (yes) await Supabase.instance.client.auth.signOut();
                    },
                  ),
                ],
                ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: Text(l.profile),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.profile),
                ),
              ],
            ),
          ),
          SectionTitle(l.hydration),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: Text(l.dailyTarget),
                  subtitle: Text(
                    hs == null
                        ? ''
                        : '${Fmt.ml(hs.dailyTargetMl)}${hs.targetSource == 'doctor' ? ' · ${l.prescribed}' : ''}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.profile),
                ),
                ListTile(
                  leading: const Icon(Icons.local_drink_outlined),
                  title: Text(l.glassesAndBottles),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.containers),
                ),
                ListTile(
                  leading: const Icon(Icons.verified_user_outlined),
                  title: Text(l.permissionGuideTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.permissionGuide),
                ),
              ],
            ),
          ),
          SectionTitle(l.appearance),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.brightness_6_outlined),
                  title: Text(l.theme),
                  trailing: DropdownButton<String>(
                    value: prefs?.themeMode ?? 'system',
                    underline: const SizedBox.shrink(),
                    items: [
                      DropdownMenuItem(
                        value: 'system',
                        child: Text(l.themeSystem),
                      ),
                      DropdownMenuItem(
                        value: 'light',
                        child: Text(l.themeLight),
                      ),
                      DropdownMenuItem(value: 'dark', child: Text(l.themeDark)),
                    ],
                    onChanged: (v) => _savePrefs(
                      ref,
                      UserPreferencesCompanion(themeMode: Value(v!)),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.translate),
                  title: Text(l.language),
                  trailing: DropdownButton<String>(
                    value: prefs?.localeCode ?? 'system',
                    underline: const SizedBox.shrink(),
                    items: [
                      DropdownMenuItem(
                        value: 'system',
                        child: Text(l.themeSystem),
                      ),
                      const DropdownMenuItem(
                        value: 'en',
                        child: Text('English'),
                      ),
                      const DropdownMenuItem(
                        value: 'hi',
                        child: Text('हिन्दी'),
                      ),
                    ],
                    onChanged: (v) => _savePrefs(
                      ref,
                      UserPreferencesCompanion(localeCode: Value(v!)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SectionTitle(l.privacyAndData),
          Card(
            child: Column(
              children: [
                if (cloud && prefs != null)
                  SwitchListTile(
                    secondary: const Icon(Icons.insights_outlined),
                    title: Text(l.usageStatsTitle),
                    subtitle: Text(l.usageStatsBody),
                    isThreeLine: true,
                    value: prefs.shareUsageStats,
                    onChanged: (v) =>
                        ref.read(usageStatsServiceProvider).setEnabled(v),
                  ),
                ListTile(
                  leading: const Icon(Icons.ios_share),
                  title: Text(l.exportData),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.export),
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: Text(l.privacyPolicy),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.privacy),
                ),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(l.terms),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.terms),
                ),
                ListTile(
                  leading: Icon(
                    Icons.delete_forever_outlined,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: Text(
                    user != null ? l.deleteAccount : l.eraseAllData,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.deleteAccount),
                ),
              ],
            ),
          ),
          if (updates != null) ...[
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.system_update_outlined),
                title: Text(l.checkForUpdates),
                subtitle: version == null ? null : Text(l.appVersion(version)),
                trailing: const Icon(Icons.chevron_right),
                onTap: version == null
                    ? null
                    : () => _checkForUpdates(context, ref, version),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Center(
            child: Text(
              'Water Reminder ${version ?? ''} · ${l.tagline}\n'
              '${l.developedBy}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
