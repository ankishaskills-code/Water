import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/config/env.dart';
import '../notifications/local_notification_gateway.dart';
import '../shared/providers.dart';
import 'sync/supabase_remote_store.dart';
import 'sync/sync_service.dart';

/// Orchestrates side effects that must follow local changes:
/// * re-plan reminders (so DONE / goal reached / settings take effect),
/// * push to the cloud when signed in and online (debounced),
/// * on resume: refresh time zone, reconcile, pull.
class AppCoordinator {
  AppCoordinator(this.ref);
  final Ref ref;

  Timer? _pushDebounce;
  Timer? _foregroundTicker;
  StreamSubscription<List<ConnectivityResult>>? _connSub;
  StreamSubscription<AuthState>? _authSub;
  bool _online = true;

  /// Call after any local data change.
  Future<void> afterLocalChange() async {
    try {
      await ref.read(reminderEngineProvider).sync();
    } catch (e, st) {
      debugPrint('Reminder sync failed: $e\n$st');
    }
    _schedulePush();
  }

  void _schedulePush() {
    _pushDebounce?.cancel();
    _pushDebounce = Timer(const Duration(seconds: 3), () => syncCloud());
  }

  /// Pull + push if a user is signed in and the device is online.
  Future<SyncResult?> syncCloud({bool preferRemote = false}) async {
    final sync = ref.read(syncServiceProvider);
    if (sync == null || !_online) return null;
    try {
      final r = await sync.syncNow(preferRemote: preferRemote);
      if (r.pulled > 0) {
        await ref.read(reminderEngineProvider).sync();
        ref.read(refreshTickProvider.notifier).bump();
      }
      return r;
    } catch (e) {
      debugPrint('Cloud sync failed (will retry): $e');
      return null;
    }
  }

  Future<void> onStart() async {
    _connSub = Connectivity().onConnectivityChanged.listen(
      (r) {
        final wasOnline = _online;
        _online = r.any((c) => c != ConnectivityResult.none);
        if (_online && !wasOnline) syncCloud();
      },
      onError: (Object _) {
        // Connectivity unavailable on this platform/build: assume online and
        // let sync attempts fail and retry through the outbox instead.
        _online = true;
      },
    );
    if (Env.isCloudConfigured) {
      _authSub = Supabase.instance.client.auth.onAuthStateChange.listen(
        (state) => _onAuth(state),
      );
    }
    _foregroundTicker = Timer.periodic(
      const Duration(minutes: 2),
      (_) => ref.read(reminderEngineProvider).sync(),
    );
    await onResume();
  }

  Future<void> onResume() async {
    final gateway = ref.read(notificationGatewayProvider);
    if (gateway is LocalNotificationGateway) {
      final tzName = await gateway.refreshTimeZone();
      await ref.read(profileRepositoryProvider).setTimeZone(tzName);
    }
    ref.read(refreshTickProvider.notifier).bump();
    await afterLocalChange();
    await syncCloud();
    unawaited(_usageAndUpdates());
  }

  /// Anonymous daily ping (if allowed) and the update check. Never throws.
  Future<void> _usageAndUpdates() async {
    String version;
    try {
      version = (await ref.read(appInfoProvider.future)).version;
    } catch (_) {
      return;
    }
    if (_online) {
      final locale = PlatformDispatcher.instance.locale;
      try {
        await ref
            .read(usageStatsServiceProvider)
            .maybePing(
              platform: switch (defaultTargetPlatform) {
                TargetPlatform.android => 'android',
                TargetPlatform.iOS => 'ios',
                _ => 'other',
              },
              appVersion: version,
              locale: locale.languageCode,
              country: locale.countryCode,
            );
      } catch (e) {
        debugPrint('Usage ping skipped: $e');
      }
    }
    final updates = ref.read(updateServiceProvider);
    if (updates == null || !_online) return;
    try {
      final r = await updates.check(version);
      if (r != null && ref.mounted) {
        ref.read(availableUpdateProvider.notifier).set(r);
      }
    } catch (e) {
      debugPrint('Update check skipped: $e');
    }
  }

  Future<void> _onAuth(AuthState state) async {
    final profiles = ref.read(profileRepositoryProvider);
    final user = state.session?.user;
    final current = await profiles.currentProfile();
    if (user != null && current?.remoteUserId != user.id) {
      // Guest → account: keep local history, back it up, adopt cloud prefs.
      await profiles.linkRemoteUser(user.id);
      await ref.read(syncServiceProvider)?.enqueueEverything();
      await syncCloud(preferRemote: true);
      await _registerDevice(user.id);
    } else if (user == null && state.event == AuthChangeEvent.signedOut) {
      await profiles.linkRemoteUser(null);
    }
  }

  Future<void> _registerDevice(String uid) async {
    try {
      final gateway = ref.read(notificationGatewayProvider);
      // The local profile id is unique per installation.
      final installId =
          (await ref.read(profileRepositoryProvider).currentProfile())!.id;
      await SupabaseRemoteStore(Supabase.instance.client)
          .upsert('user_devices', [
            {
              'user_id': uid,
              'device_id': installId,
              'platform': defaultTargetPlatform.name,
              'time_zone': gateway.timeZoneName,
              'last_seen_at': DateTime.now().toUtc().toIso8601String(),
            },
          ], onConflict: 'user_id,device_id');
    } catch (e) {
      debugPrint('Device registration skipped: $e');
    }
  }

  void dispose() {
    _pushDebounce?.cancel();
    _foregroundTicker?.cancel();
    _connSub?.cancel();
    _authSub?.cancel();
  }
}

final appCoordinatorProvider = Provider<AppCoordinator>((ref) {
  final c = AppCoordinator(ref);
  ref.onDispose(c.dispose);
  return c;
});
