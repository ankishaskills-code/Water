import 'dart:io';

import 'package:flutter/services.dart';

/// Talks to MainActivity: when a reminder alarm opens the app full screen
/// over the lock screen, the activity is allowed to show above the keyguard
/// only until the alarm is answered.
class AlarmWindow {
  AlarmWindow._();
  static const _channel = MethodChannel('hydratrack/alarm_window');

  /// Stop showing over the lock screen (no-op elsewhere).
  static Future<void> release() async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>('release');
    } on MissingPluginException {
      // Tests / platforms without the native side.
    } on PlatformException {
      // Never block answering a reminder on this.
    }
  }
}
