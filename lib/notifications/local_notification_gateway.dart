import 'dart:io';
import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../services/reminder/notification_gateway.dart';
import '../services/reminder/reminder_models.dart';

/// Action identifiers shared by Android actions and the iOS category.
class ReminderActions {
  ReminderActions._();
  static const done = 'hydra_done';
  static const snooze = 'hydra_snooze';
  static const skip = 'hydra_skip';
  static const iosCategory = 'hydra_reminder';
  static const channelId = 'hydration_reminders';
}

/// Permission / capability snapshot for the setup guide.
class NotificationCapabilities {
  const NotificationCapabilities({
    required this.notificationsEnabled,
    required this.exactAlarmsAllowed,
  });
  final bool? notificationsEnabled;

  /// Android 12+: whether exact alarms may be scheduled. Null elsewhere.
  final bool? exactAlarmsAllowed;
}

/// [NotificationGateway] backed by flutter_local_notifications.
///
/// * Android: exact alarms when the user allowed them (falls back to
///   inexact-while-idle otherwise), reboot rescheduling via the plugin's boot
///   receiver, action buttons handled in a background isolate.
/// * iOS: a notification category with Done / Snooze / Skip; pending
///   notifications are capped below the 64-item OS limit and topped up
///   whenever the app or an action runs (rolling window).
class LocalNotificationGateway implements NotificationGateway {
  LocalNotificationGateway._();
  static final instance = LocalNotificationGateway._();

  final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  String _tzName = 'UTC';
  bool? _exactAllowed;

  @override
  String get timeZoneName => _tzName;

  @override
  int get budget => Platform.isIOS ? 60 : 200;

  @override
  int get horizonDays => Platform.isIOS ? 2 : 3;

  /// Loads tz data and sets the device's zone as `tz.local`. Returns the IANA
  /// zone name. Called on start and on every resume (time-zone changes).
  Future<String> refreshTimeZone() async {
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
      _tzName = info.identifier;
    } catch (e) {
      debugPrint('Time zone lookup failed, using UTC: $e');
      tz.setLocalLocation(tz.UTC);
      _tzName = 'UTC';
    }
    return _tzName;
  }

  Future<void> initialize({
    DidReceiveNotificationResponseCallback? onResponse,
    DidReceiveBackgroundNotificationResponseCallback? onBackgroundResponse,
    String snoozeLabel = 'Snooze',
    String doneLabel = 'Done',
    String skipLabel = 'Skip',
  }) async {
    await refreshTimeZone();
    final ios = DarwinInitializationSettings(
      // Permission is requested explicitly from onboarding / setup guide.
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: [
        DarwinNotificationCategory(
          ReminderActions.iosCategory,
          actions: [
            DarwinNotificationAction.plain(ReminderActions.done, doneLabel),
            DarwinNotificationAction.plain(ReminderActions.snooze, snoozeLabel),
            DarwinNotificationAction.plain(
              ReminderActions.skip,
              skipLabel,
              options: {DarwinNotificationActionOption.destructive},
            ),
          ],
        ),
      ],
    );
    await plugin.initialize(
      settings: InitializationSettings(
        android: const AndroidInitializationSettings('ic_stat_drop'),
        iOS: ios,
      ),
      onDidReceiveNotificationResponse: onResponse,
      onDidReceiveBackgroundNotificationResponse: onBackgroundResponse,
    );
    _initialized = true;
    await _refreshExact();
  }

  AndroidFlutterLocalNotificationsPlugin? get _android => plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  IOSFlutterLocalNotificationsPlugin? get _ios => plugin
      .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin
      >();

  Future<void> _refreshExact() async {
    if (!Platform.isAndroid) return;
    _exactAllowed = await _android?.canScheduleExactNotifications();
  }

  Future<NotificationCapabilities> capabilities() async {
    if (Platform.isAndroid) {
      await _refreshExact();
      return NotificationCapabilities(
        notificationsEnabled: await _android?.areNotificationsEnabled(),
        exactAlarmsAllowed: _exactAllowed,
      );
    }
    final perms = await _ios?.checkPermissions();
    return NotificationCapabilities(
      notificationsEnabled: perms?.isEnabled,
      exactAlarmsAllowed: null,
    );
  }

  Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      return await _android?.requestNotificationsPermission() ?? false;
    }
    return await _ios?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        ) ??
        false;
  }

  Future<bool> requestExactAlarms() async {
    if (!Platform.isAndroid) return true;
    final r = await _android?.requestExactAlarmsPermission() ?? false;
    await _refreshExact();
    return r;
  }

  Future<NotificationAppLaunchDetails?> launchDetails() =>
      plugin.getNotificationAppLaunchDetails();

  @override
  Future<List<OsNotification>> pending() async {
    if (!_initialized) return const [];
    final list = await plugin.pendingNotificationRequests();
    return [for (final p in list) OsNotification(id: p.id, payload: p.payload)];
  }

  @override
  Future<List<OsNotification>> delivered() async {
    if (!_initialized) return const [];
    try {
      final list = await plugin.getActiveNotifications();
      return [
        for (final a in list)
          if (a.id != null) OsNotification(id: a.id!, payload: a.payload),
      ];
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<void> schedule(
    PlannedNotification n,
    NotificationContent c,
    ReminderPayload payload,
  ) async {
    final android = AndroidNotificationDetails(
      ReminderActions.channelId,
      c.channelName,
      channelDescription: c.channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
      icon: 'ic_stat_drop',
      color: const Color(0xFF1E88E5),
      groupKey: 'hydratrack.reminders.${n.eventKey}',
      timeoutAfter: c.timeoutAfter?.inMilliseconds,
      // Swiping away is allowed but deliberately means nothing.
      autoCancel: false,
      actions: [
        AndroidNotificationAction(
          ReminderActions.done,
          c.actionDone,
          cancelNotification: true,
        ),
        AndroidNotificationAction(
          ReminderActions.snooze,
          c.actionSnooze,
          cancelNotification: true,
        ),
        AndroidNotificationAction(
          ReminderActions.skip,
          c.actionSkip,
          cancelNotification: true,
        ),
      ],
    );
    final ios = DarwinNotificationDetails(
      categoryIdentifier: ReminderActions.iosCategory,
      threadIdentifier: 'hydra-${n.eventKey}',
      interruptionLevel: InterruptionLevel.timeSensitive,
      presentAlert: true,
      presentBanner: true,
      presentList: true,
      presentSound: true,
    );
    final mode = (_exactAllowed ?? false)
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
    await plugin.zonedSchedule(
      id: n.id,
      scheduledDate: tz.TZDateTime.from(n.fireAt, tz.local),
      notificationDetails: NotificationDetails(android: android, iOS: ios),
      androidScheduleMode: mode,
      title: c.title,
      body: c.body,
      payload: payload.encode(),
    );
  }

  @override
  Future<void> cancel(int id) => plugin.cancel(id: id);
}
