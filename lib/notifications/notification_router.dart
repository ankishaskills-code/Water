import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../routing/app_router.dart';
import '../services/app_coordinator.dart';
import '../services/reminder/notification_gateway.dart';
import '../services/sync/supabase_remote_store.dart';
import '../shared/providers.dart';
import 'alarm_window.dart';
import 'local_notification_gateway.dart';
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
    if (r.payload == LocalNotificationGateway.testAlarmPayload) {
      appRouter.push(Routes.testAlarm);
      return;
    }
    final p = ReminderPayload.decode(r.payload);
    if (p == null) {
      // Not ours: never stay over the lock screen.
      AlarmWindow.release();
      return;
    }
    // Opened from the alarm: the screen rings until Done / Snooze.
    appRouter.push('${Routes.reminder(p.day, p.slotMinute)}?alarm=1');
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
