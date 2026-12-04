import 'dart:io';
import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:hydra_ringer/hydra_ringer.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../services/reminder/notification_gateway.dart';
import '../services/reminder/reminder_models.dart';

/// Action identifiers shared by Android actions and the iOS category.
class ReminderActions {
  ReminderActions._();
  static const done = 'hydra_done';
  static const snooze = 'hydra_snooze';
  static const iosCategory = 'hydra_reminder';

  /// Alarm-style channel. Android channel settings (sound, importance) are
  /// fixed once created, so a style change needs a new id.
  static const channelId = 'hydration_alarms';

  /// Android with the ringer service: the notification itself is silent
  /// (the service plays the tone), so one channel serves every tone.
  static const ringChannelId = 'hydration_ring';

  /// Channels used by older versions; deleted on start.
  static const legacyChannelIds = ['hydration_reminders'];

  /// The phone's default alarm tone.
  static const defaultSound = 'content://settings/system/alarm_alert';

  /// Channel for a tone. Android fixes a channel's sound once it exists, so
  /// every chosen tone gets its own channel (same id for the same tone).
  static String channelFor(String? soundUri) {
    if (soundUri == null || soundUri == defaultSound) return channelId;
    var h = 0x811c9dc5; // FNV-1a, stable across runs and isolates
    for (final c in soundUri.codeUnits) {
      h = ((h ^ c) * 0x01000193) & 0xffffffff;
    }
    return '${channelId}_${h.toRadixString(16)}';
  }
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

/// Android FLAG_INSISTENT: the sound repeats until the user responds or
/// opens the notification shade (like an alarm clock).
const _flagInsistent = 4;

/// [NotificationGateway] backed by flutter_local_notifications.
///
/// * Android: exact alarms when the user allowed them (falls back to
///   inexact-while-idle otherwise), reboot rescheduling via the plugin's boot
///   receiver, action buttons handled in a background isolate.
/// * Android reminders behave like an alarm: alarm sound on the alarm audio
///   stream, repeating until answered, full-screen over the lock screen, and
///   they cannot be swiped away — only Done or Snooze clear them.
/// * iOS: a notification category with Done / Snooze; pending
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

  /// Android with exact alarms: the ringer service rings until the
  /// reminder is answered. Otherwise the notification sound alerts.
  bool get _ring => Platform.isAndroid && (_exactAllowed ?? false);

  @override
  String get alertStyle => _ring ? 'ring2' : 'sound2';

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
    // Ringer mode uses one silent channel; drop the per-tone sound channels.
    if (_ring) await removeUnusedAlarmChannels(null);
    for (final id in ReminderActions.legacyChannelIds) {
      try {
        await _android?.deleteNotificationChannel(channelId: id);
      } catch (_) {}
    }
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

  /// Android 14+: opens the system screen to allow full-screen alarms
  /// (granted by default for apps installed outside the Play Store).
  Future<bool> requestFullScreenAlarms() async {
    if (!Platform.isAndroid) return true;
    return await _android?.requestFullScreenIntentPermission() ?? false;
  }

  /// Exact, Doze-proof scheduling when exact alarms are allowed; otherwise
  /// the OS may delay reminders. Not `alarmClock`: that would replace the
  /// user's own alarm as the phone's "next alarm" (and tapping it there
  /// would open this app).
  AndroidScheduleMode get _scheduleMode => (_exactAllowed ?? false)
      ? AndroidScheduleMode.exactAllowWhileIdle
      : AndroidScheduleMode.inexactAllowWhileIdle;

  AndroidNotificationDetails _alarmDetails({
    required String channelName,
    required String channelDescription,
    required String groupKey,
    required List<AndroidNotificationAction> actions,
    Duration? timeoutAfter,
    String? soundUri,
  }) => AndroidNotificationDetails(
    _ring
        ? ReminderActions.ringChannelId
        : ReminderActions.channelFor(soundUri),
    channelName,
    channelDescription: channelDescription,
    importance: Importance.max,
    priority: Priority.max,
    category: AndroidNotificationCategory.alarm,
    // Alarm behaviour: alarm tone on the alarm stream (plays in silent mode
    // like an alarm clock), repeating until answered, vibration, full screen
    // over the lock screen.
    // With the ringer service the notification is silent: the service
    // plays the tone and vibrates until the reminder is answered.
    playSound: !_ring,
    sound: _ring
        ? null
        : UriAndroidNotificationSound(soundUri ?? ReminderActions.defaultSound),
    audioAttributesUsage: AudioAttributesUsage.alarm,
    additionalFlags: _ring ? null : Int32List.fromList(const [_flagInsistent]),
    enableVibration: !_ring,
    vibrationPattern: _ring
        ? null
        : Int64List.fromList(const [0, 800, 500, 800, 500, 800]),
    fullScreenIntent: true,
    visibility: NotificationVisibility.public,
    icon: 'ic_stat_drop',
    color: const Color(0xFF1E88E5),
    groupKey: groupKey,
    timeoutAfter: timeoutAfter?.inMilliseconds,
    // Cannot be swiped away: only Done / Snooze (or reaching the goal)
    // clear a reminder.
    ongoing: true,
    autoCancel: false,
    actions: actions,
  );

  /// Id outside the reminder id range (max ≈ 46 million).
  static const testAlarmId = 999999999;

  /// Payload of the test alarm (opens the test alarm screen).
  static const testAlarmPayload = 'hydra_test_alarm';

  /// Fires one real alarm after [delay] so the user can check sound, lock
  /// screen and permissions. It carries no reminder payload, so it never
  /// changes any data.
  Future<void> scheduleTestAlarm({
    required String title,
    required String body,
    required String stopLabel,
    required String channelName,
    required String channelDescription,
    String? soundUri,
    Duration delay = const Duration(seconds: 10),
  }) async {
    await _refreshExact();
    final at = tz.TZDateTime.now(tz.local).add(delay);
    if (_ring) {
      await HydraRinger.schedule(
        id: testAlarmId,
        at: at,
        title: title,
        body: body,
        soundUri: soundUri,
      );
    }
    await plugin.zonedSchedule(
      id: testAlarmId,
      scheduledDate: at,
      notificationDetails: NotificationDetails(
        android: _alarmDetails(
          channelName: channelName,
          channelDescription: channelDescription,
          groupKey: 'hydratrack.test',
          soundUri: soundUri,
          actions: [
            AndroidNotificationAction(
              'hydra_test_stop',
              stopLabel,
              cancelNotification: true,
            ),
          ],
        ),
        iOS: const DarwinNotificationDetails(
          interruptionLevel: InterruptionLevel.timeSensitive,
          presentAlert: true,
          presentBanner: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: _scheduleMode,
      title: title,
      body: body,
      payload: testAlarmPayload,
    );
  }

  /// Deletes alarm channels of tones no longer in use (after the user picks
  /// another tone and the reminders were re-created on the new channel).
  Future<void> removeUnusedAlarmChannels(String? soundUri) async {
    final android = _android;
    if (android == null) return;
    final keep = _ring
        ? ReminderActions.ringChannelId
        : ReminderActions.channelFor(soundUri);
    try {
      for (final ch in await android.getNotificationChannels() ?? const []) {
        final ours =
            ch.id.startsWith(ReminderActions.channelId) ||
            ch.id == ReminderActions.ringChannelId;
        if (ours && ch.id != keep) {
          await android.deleteNotificationChannel(channelId: ch.id);
        }
      }
    } catch (_) {}
  }

  /// How many reminder alarms are currently registered with the OS.
  Future<int> scheduledReminderCount() async =>
      (await pending()).where((o) => o.id != testAlarmId).length;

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
    final android = _alarmDetails(
      channelName: c.channelName,
      channelDescription: c.channelDescription,
      groupKey: 'hydratrack.reminders.${n.eventKey}',
      timeoutAfter: c.timeoutAfter,
      soundUri: c.soundUri,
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
    final mode = _scheduleMode;
    await plugin.zonedSchedule(
      id: n.id,
      scheduledDate: tz.TZDateTime.from(n.fireAt, tz.local),
      notificationDetails: NotificationDetails(android: android, iOS: ios),
      androidScheduleMode: mode,
      title: c.title,
      body: c.body,
      payload: payload.encode(),
    );
    if (_ring) {
      await HydraRinger.schedule(
        id: n.id,
        at: n.fireAt,
        title: c.title,
        body: c.body,
        soundUri: c.soundUri,
      );
    }
  }

  @override
  Future<void> cancel(int id) async {
    await plugin.cancel(id: id);
    if (Platform.isAndroid) await HydraRinger.cancel(id);
  }
}
