import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../database/app_database.dart';
import '../services/reminder/notification_gateway.dart';
import '../services/reminder/reminder_engine.dart';
import 'local_notification_gateway.dart';

/// Applies a notification action (DONE / SNOOZE / SKIP) with [engine].
/// Returns true if the response was an action that was handled. A plain tap
/// (no action id) is left to the UI, which opens the reminder screen.
/// Dismissal is never treated as completion.
Future<bool> applyNotificationAction(
  ReminderEngine engine,
  NotificationResponse r,
) async {
  final payload = ReminderPayload.decode(r.payload);
  if (payload == null) return false;
  switch (r.actionId) {
    case ReminderActions.done:
      await engine.markDone(payload.day, payload.slotMinute);
      return true;
    case ReminderActions.snooze:
      await engine.snooze(payload.day, payload.slotMinute);
      return true;
    case ReminderActions.skip:
      await engine.skip(payload.day, payload.slotMinute);
      return true;
    default:
      return false;
  }
}

/// Entry point the OS calls in a background isolate when the user presses an
/// action button while the app is not in the foreground (or not running).
@pragma('vm:entry-point')
Future<void> notificationBackgroundHandler(NotificationResponse r) async {
  DartPluginRegistrant.ensureInitialized();
  final db = AppDatabase.open();
  try {
    final gateway = LocalNotificationGateway.instance;
    await gateway.initialize(
      onBackgroundResponse: notificationBackgroundHandler,
    );
    final engine = ReminderEngine(db: db, gateway: gateway);
    await applyNotificationAction(engine, r);
  } catch (e, st) {
    debugPrint('Background notification action failed: $e\n$st');
  } finally {
    await db.close();
  }
}
