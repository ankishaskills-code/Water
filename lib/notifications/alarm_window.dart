import 'dart:io';

import 'package:flutter/services.dart';
import 'package:hydra_ringer/hydra_ringer.dart';

/// Talks to MainActivity (Android): the alarm screen over the lock screen
/// and the in-app alarm tone that rings until the reminder is answered.
class AlarmWindow {
  AlarmWindow._();
  static const _channel = MethodChannel('hydratrack/alarm_window');

  static Future<void> _call(String method, [Object? args]) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>(method, args);
    } on MissingPluginException {
      // Tests / platforms without the native side.
    } on PlatformException {
      // Never block answering a reminder on this.
    }
  }

  /// Loop the chosen tone ([soundUri], or the phone's alarm tone when null
  /// or unplayable) at alarm volume and vibrate.
  /// Rings through the ringer service, so it continues even if this screen
  /// goes away, until Done / Snooze (or Stop on the test alarm).
  static Future<void> startRinging({
    String? soundUri,
    String title = '',
  }) async {
    await HydraRinger.ringNow(soundUri: soundUri, title: title);
    await _call('keepScreenOn');
  }

  /// Opens the system tone picker. Returns null when cancelled; otherwise
  /// the picked tone, whose `uri` is null for the phone's default.
  static Future<PickedSound?> pickSound(String? current) async {
    if (!Platform.isAndroid) return null;
    try {
      final r = await _channel.invokeMapMethod<String, Object?>('pickSound', {
        'current': current,
      });
      if (r == null) return null;
      return PickedSound(r['uri'] as String?, r['name'] as String?);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  static Future<void> stopRinging() => HydraRinger.stop();

  /// Stop ringing and stop showing over the lock screen.
  static Future<void> release() async {
    await HydraRinger.stop();
    await _call('release');
  }
}

/// A tone from the system picker; [uri] null = the phone's default alarm.
class PickedSound {
  const PickedSound(this.uri, this.name);
  final String? uri;
  final String? name;
}
