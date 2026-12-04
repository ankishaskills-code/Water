import 'dart:io';

import 'package:flutter/services.dart';

/// Talks to MainActivity (Android): the alarm screen over the lock screen
/// and the in-app alarm tone that rings until the reminder is answered.
class AlarmWindow {
  AlarmWindow._();
  static const _channel = MethodChannel('hydratrack/alarm_window');

  static Future<void> _call(String method) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>(method);
    } on MissingPluginException {
      // Tests / platforms without the native side.
    } on PlatformException {
      // Never block answering a reminder on this.
    }
  }

  /// Loop the phone's alarm tone (alarm volume) and vibrate.
  static Future<void> startRinging() => _call('startRinging');

  static Future<void> stopRinging() => _call('stopRinging');

  /// Stop ringing and stop showing over the lock screen.
  static Future<void> release() => _call('release');
}
