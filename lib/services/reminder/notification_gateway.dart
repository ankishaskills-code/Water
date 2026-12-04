import 'dart:convert';

import 'reminder_models.dart';

/// Text shown in a reminder notification.
class NotificationContent {
  const NotificationContent({
    required this.title,
    required this.body,
    required this.actionDone,
    required this.actionSnooze,
    required this.channelName,
    required this.channelDescription,
    this.timeoutAfter,
    this.soundUri,
  });
  final String title;
  final String body;
  final String actionDone;
  final String actionSnooze;
  final String channelName;
  final String channelDescription;

  /// When the next repeat of the same reminder will replace this alert, the
  /// OS may auto-remove this one at that time (Android) so the tray never
  /// shows stacked copies of one reminder.
  final Duration? timeoutAfter;

  /// Android: the user's chosen alarm tone; null = phone default.
  final String? soundUri;

  /// Part of every schedule fingerprint; see ReminderEngine.
  static const styleVersion = 'alarm3';
}

/// What the OS reports about a notification of ours (pending or delivered).
class OsNotification {
  const OsNotification({required this.id, this.payload});
  final int id;
  final String? payload;
}

/// Payload attached to every reminder notification. Carries enough to
/// identify the reminder slot in any isolate, plus a fingerprint so the
/// scheduler can detect stale scheduled notifications.
class ReminderPayload {
  const ReminderPayload({
    required this.day,
    required this.slotMinute,
    required this.sequence,
    required this.fingerprint,
  });

  final String day;
  final int slotMinute;
  final int sequence;
  final String fingerprint;

  String get eventKey => '$day|$slotMinute';

  String encode() => jsonEncode({
    'ht': 1,
    'd': day,
    'm': slotMinute,
    's': sequence,
    'f': fingerprint,
  });

  static ReminderPayload? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final j = jsonDecode(raw);
      if (j is! Map || j['ht'] != 1) return null;
      return ReminderPayload(
        day: j['d'] as String,
        slotMinute: j['m'] as int,
        sequence: j['s'] as int,
        fingerprint: j['f'] as String,
      );
    } catch (_) {
      return null;
    }
  }
}

/// Abstraction over the OS notification APIs so the reminder engine can be
/// tested without a device.
abstract class NotificationGateway {
  Future<List<OsNotification>> pending();
  Future<List<OsNotification>> delivered();
  Future<void> schedule(
    PlannedNotification n,
    NotificationContent content,
    ReminderPayload payload,
  );
  Future<void> cancel(int id);

  /// Max pending notifications this platform tolerates (iOS: 64).
  int get budget;

  /// Days ahead to plan.
  int get horizonDays;

  /// Identifier of the current time zone — part of the fingerprint so a
  /// time-zone change reschedules everything.
  String get timeZoneName;

  /// How alerts are delivered (e.g. Android ringer service vs. notification
  /// sound) — part of the fingerprint so a change re-creates every alert.
  String get alertStyle;
}
