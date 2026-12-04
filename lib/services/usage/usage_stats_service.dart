import 'package:drift/drift.dart';

import '../../core/time/clock.dart';
import '../../core/utils/date_utils.dart';
import '../../database/app_database.dart';

/// What the anonymous daily ping contains. Nothing else is ever sent.
class UsagePing {
  const UsagePing({
    required this.installId,
    required this.platform,
    required this.appVersion,
    this.locale,
    this.country,
  });
  final String installId;
  final String platform; // android | ios | other
  final String appVersion;
  final String? locale;
  final String? country; // ISO 3166 alpha-2 from the device locale

  Map<String, dynamic> toParams() => {
    'p_install_id': installId,
    'p_platform': platform,
    'p_app_version': appVersion,
    'p_locale': locale,
    'p_country': country,
  };
}

/// Transport for [UsageStatsService] (Supabase RPC in the app, fake in tests).
abstract class UsageStatsSender {
  Future<void> send(UsagePing ping);
  Future<void> forget(String installId);
}

/// Sends at most one anonymous ping per local day, only with consent.
/// Failures are silent and retried on the next app start/resume.
class UsageStatsService {
  UsageStatsService(this.db, this.sender, {this._clock = const SystemClock()});

  final AppDatabase db;
  final UsageStatsSender? sender;
  final Clock _clock;

  Future<UserPreferencesRow?> _prefs() =>
      (db.select(db.userPreferences)..limit(1)).getSingleOrNull();

  // Device-local columns: written without touching updatedAt / the outbox.
  Future<void> _write(String id, UserPreferencesCompanion c) =>
      (db.update(db.userPreferences)..where((t) => t.id.equals(id))).write(c);

  /// Returns true if a ping was sent now.
  Future<bool> maybePing({
    required String platform,
    required String appVersion,
    String? locale,
    String? country,
  }) async {
    final s = sender;
    final p = await _prefs();
    if (s == null || p == null || !p.shareUsageStats) return false;
    final today = DayKey.of(_clock.now());
    if (p.lastPingDate == today) return false;

    var installId = p.installId;
    if (installId == null) {
      installId = Ids.random();
      await _write(p.id, UserPreferencesCompanion(installId: Value(installId)));
    }
    try {
      await s.send(
        UsagePing(
          installId: installId,
          platform: platform,
          appVersion: appVersion,
          locale: locale,
          country: _country(country),
        ),
      );
    } catch (_) {
      return false; // offline etc. → try again later
    }
    await _write(p.id, UserPreferencesCompanion(lastPingDate: Value(today)));
    return true;
  }

  /// Turns the ping on or off. Turning it off asks the server to delete this
  /// install's record and forgets the id, so re-enabling starts fresh.
  Future<void> setEnabled(bool enabled) async {
    final p = await _prefs();
    if (p == null) return;
    if (!enabled && p.installId != null) {
      try {
        await sender?.forget(p.installId!);
      } catch (_) {
        // Offline: the record simply stops being updated.
      }
    }
    await _write(
      p.id,
      UserPreferencesCompanion(
        shareUsageStats: Value(enabled),
        installId: enabled ? const Value.absent() : const Value(null),
        lastPingDate: const Value(null),
      ),
    );
  }

  static String? _country(String? c) {
    if (c == null) return null;
    final u = c.toUpperCase();
    return RegExp(r'^[A-Z]{2}$').hasMatch(u) ? u : null;
  }
}
