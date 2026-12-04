import 'dart:ui' show PlatformDispatcher;

/// Notification strings. Kept outside the widget localisation system because
/// notifications are built in background isolates without a BuildContext.
class NotificationTexts {
  const NotificationTexts._(this.code);
  final String code;

  /// [localeCode] is the user preference (`system`, `en`, `hi`).
  static NotificationTexts of(String? localeCode) {
    final code = (localeCode == null || localeCode == 'system')
        ? PlatformDispatcher.instance.locale.languageCode
        : localeCode;
    return NotificationTexts._(code == 'hi' ? 'hi' : 'en');
  }

  bool get _hi => code == 'hi';

  String get channelName => _hi ? 'पानी रिमाइंडर' : 'Water reminders';
  String get channelDescription => _hi
      ? 'जब तक आप पुष्टि न करें, पानी पीने के रिमाइंडर'
      : 'Hydration reminders that repeat until you respond';

  String title({required bool isRepeat, required bool isSnooze}) {
    if (isSnooze) {
      return _hi
          ? 'स्नूज़ खत्म — पानी पीने का समय'
          : 'Snooze over — time to drink';
    }
    if (isRepeat) {
      return _hi ? 'रिमाइंडर अभी बाकी है 💧' : 'Reminder still pending 💧';
    }
    return _hi ? 'पानी पीने का समय 💧' : 'Time to drink water 💧';
  }

  String body(int amountMl) => _hi
      ? '$amountMl ml दर्ज करने के लिए "हो गया" दबाएँ, या मात्रा चुनने के लिए खोलें।'
      : 'Tap Done to log $amountMl ml, or open to choose an amount.';

  String actionDone(int amountMl) =>
      _hi ? 'हो गया ($amountMl ml)' : 'Done ($amountMl ml)';
  String get actionDoneShort => _hi ? 'हो गया' : 'Done';
  String actionSnooze(int minutes) =>
      _hi ? '$minutes मिनट बाद' : 'Snooze $minutes min';
  String get actionSnoozeShort => _hi ? 'स्नूज़' : 'Snooze';
  String get actionSkip => _hi ? 'छोड़ें' : 'Skip';
}
