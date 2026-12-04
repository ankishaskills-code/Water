import 'dart:io';

import 'package:flutter/services.dart';

/// Alarm-clock style ringing for reminders (Android only; no-op elsewhere).
///
/// A ring is scheduled with the same id as its reminder notification. At
/// that time a foreground service loops the alarm tone and vibrates for as
/// long as the notification is showing, so the alarm stops only when the
/// reminder is answered (or cleared by the app), never by itself.
class HydraRinger {
  HydraRinger._();
  static const _channel = MethodChannel('hydra_ringer');

  static Future<T?> _call<T>(
    String method, [
    Map<String, Object?>? args,
  ]) async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Whether rings can be scheduled (exact alarms allowed).
  static Future<bool> canRing() async => await _call<bool>('canRing') ?? false;

  static Future<bool> schedule({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    String? soundUri,
  }) async =>
      await _call<bool>('schedule', {
        'id': id,
        'atMs': at.millisecondsSinceEpoch,
        'sound': soundUri,
        'title': title,
        'body': body,
      }) ??
      false;

  static Future<void> cancel(int id) => _call<void>('cancel', {'id': id});

  /// Ring now until [stop] (the in-app alarm screen).
  static Future<void> ringNow({String? soundUri, String title = ''}) =>
      _call<void>('ringNow', {'sound': soundUri, 'title': title});

  static Future<void> stop() => _call<void>('stop');
}
