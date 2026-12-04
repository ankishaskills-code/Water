/// Date helpers. HydraTrack identifies a "day" by the user's local calendar
/// date at the moment of logging, stored as an ISO `yyyy-MM-dd` key. Daily
/// progress therefore "resets" at local midnight without any job having to
/// run, and history is never rewritten when the user changes time zone.
class DayKey {
  DayKey._();

  static String of(DateTime localDateTime) {
    final d = localDateTime;
    return '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  /// Parses a day key into a local midnight [DateTime].
  static DateTime parse(String key) {
    final parts = key.split('-');
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  static String addDays(String key, int days) {
    final d = parse(key);
    return of(DateTime(d.year, d.month, d.day + days));
  }

  /// Days since 1970-01-01 for the calendar date (timezone independent).
  static int epochDay(String key) {
    final d = parse(key);
    return DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
  }

  static List<String> range(String fromInclusive, String toInclusive) {
    final out = <String>[];
    var cur = fromInclusive;
    while (cur.compareTo(toInclusive) <= 0) {
      out.add(cur);
      cur = addDays(cur, 1);
    }
    return out;
  }

  /// Monday of the week containing [key].
  static String weekStart(String key) {
    final d = parse(key);
    return of(DateTime(d.year, d.month, d.day - (d.weekday - 1)));
  }

  static String monthStart(String key) {
    final d = parse(key);
    return of(DateTime(d.year, d.month, 1));
  }

  static String monthEnd(String key) {
    final d = parse(key);
    return of(DateTime(d.year, d.month + 1, 0));
  }
}

/// Minutes since local midnight helpers (0..1439).
class MinuteOfDay {
  MinuteOfDay._();

  static int of(DateTime t) => t.hour * 60 + t.minute;

  /// Builds a local wall-clock [DateTime] for [dayKey] at [minute]. Uses the
  /// normalising [DateTime] constructor so DST gaps resolve sensibly.
  static DateTime at(String dayKey, int minute) {
    final d = DayKey.parse(dayKey);
    return DateTime(d.year, d.month, d.day, 0, minute);
  }

  static String format(int minute, {bool use24h = true}) {
    final h = minute ~/ 60;
    final m = minute % 60;
    if (use24h) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
    }
    final suffix = h < 12 ? 'AM' : 'PM';
    final h12 = h % 12 == 0 ? 12 : h % 12;
    return '$h12:${m.toString().padLeft(2, '0')} $suffix';
  }

  /// True if [minute] falls inside [start, end). Supports ranges that cross
  /// midnight (e.g. 22:00 → 07:00). An empty range (start == end) contains
  /// nothing.
  static bool inRange(int minute, int start, int end) {
    if (start == end) return false;
    if (start < end) return minute >= start && minute < end;
    return minute >= start || minute < end;
  }
}
