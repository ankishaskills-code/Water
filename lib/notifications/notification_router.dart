import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../routing/app_router.dart';
import '../services/app_coordinator.dart';
import '../services/reminder/notification_gateway.dart';
import '../services/sync/supabase_remote_store.dart';
import '../shared/providers.dart';
import 'alarm_window.dart';
import 'notification_dispatcher.dart';

/// Holder so `main` can pass the secure storage without importing the sync
/// layer twice.
class SecureSessionStorageHolder {
  SecureSessionStorageHolder._();
  static final storage = SecureSessionStorage();
}

/// Handles notification responses that arrive while the UI isolate is alive.
class NotificationRouter {
  NotificationRouter._();
  static ProviderContainer? _container;
  static NotificationResponse? pendingLaunch;

  static void attach(ProviderContainer c) => _container = c;

  static Future<void> onForegroundResponse(NotificationResponse r) async {
    final c = _container;
    if (c == null) return;
    final handled = await applyNotificationAction(
      c.read(reminderEngineProvider),
      r,
    );
    if (handled) {
      c.read(refreshTickProvider.notifier).bump();
      await c.read(appCoordinatorProvider).afterLocalChange();
      return;
    }
    openFromTap(r);
  }

  /// A tap on the notification body opens the reminder screen, where the
  /// user can choose the exact amount.
  static void openFromTap(NotificationResponse r) {
    final p = ReminderPayload.decode(r.payload);
    if (p == null) {
      // Not a reminder (e.g. the test alarm): never stay over the lock screen.
      AlarmWindow.release();
      return;
    }
    appRouter.push('/reminder/${p.day}/${p.slotMinute}');
  }

  static void consumeLaunch() {
    final r = pendingLaunch;
    pendingLaunch = null;
    if (r == null) return;
    if (r.actionId == null || r.actionId!.isEmpty) {
      openFromTap(r);
    } else {
      onForegroundResponse(r);
    }
  }
}
