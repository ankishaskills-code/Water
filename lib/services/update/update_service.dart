import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';

import '../../core/time/clock.dart';
import '../../database/app_database.dart';

/// A published app release (from GitHub Releases).
class ReleaseInfo {
  const ReleaseInfo({
    required this.version,
    required this.pageUrl,
    this.apkUrl,
    this.notes = '',
  });
  final String version; // e.g. 1.0.1 or 1.0.1+2
  final String pageUrl;
  final String? apkUrl;
  final String notes;

  /// Where "Download" should go: the APK itself if attached, else the page.
  String get downloadUrl => apkUrl ?? pageUrl;
}

abstract class ReleaseSource {
  Future<ReleaseInfo?> latest();
}

/// Reads the latest release of a public GitHub repository. No token: the
/// unauthenticated limit (60/hour per IP) is far above one check per day.
class GithubReleaseSource implements ReleaseSource {
  GithubReleaseSource(this.repo);
  final String repo; // owner/name

  @override
  Future<ReleaseInfo?> latest() async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await client.getUrl(
        Uri.https('api.github.com', '/repos/$repo/releases/latest'),
      );
      req.headers
        ..set(HttpHeaders.acceptHeader, 'application/vnd.github+json')
        ..set(HttpHeaders.userAgentHeader, 'HydraTrack-App');
      final res = await req.close().timeout(const Duration(seconds: 15));
      if (res.statusCode == 404) return null; // no release yet
      if (res.statusCode != 200) {
        throw HttpException('GitHub releases: HTTP ${res.statusCode}');
      }
      final body = await res.transform(utf8.decoder).join();
      return parse(jsonDecode(body) as Map<String, dynamic>);
    } finally {
      client.close(force: true);
    }
  }

  static ReleaseInfo? parse(Map<String, dynamic> j) {
    if (j['draft'] == true || j['prerelease'] == true) return null;
    final tag = (j['tag_name'] as String?)?.trim();
    if (tag == null || AppVersion.tryParse(tag) == null) return null;
    String? apk;
    for (final a in (j['assets'] as List? ?? const [])) {
      final m = a as Map<String, dynamic>;
      if ((m['name'] as String? ?? '').toLowerCase().endsWith('.apk')) {
        apk = m['browser_download_url'] as String?;
        break;
      }
    }
    return ReleaseInfo(
      version: tag.replaceFirst(RegExp('^[vV]'), ''),
      pageUrl: j['html_url'] as String? ?? '',
      apkUrl: apk,
      notes: (j['body'] as String? ?? '').trim(),
    );
  }
}

/// `major.minor.patch[+build]`, compared numerically.
class AppVersion implements Comparable<AppVersion> {
  const AppVersion(this.parts, this.build);
  final List<int> parts;
  final int build;

  static AppVersion? tryParse(String s) {
    final m = RegExp(r'^[vV]?(\d+)(?:\.(\d+))?(?:\.(\d+))?(?:\+(\d+))?$')
        .firstMatch(s.trim());
    if (m == null) return null;
    int g(int i) => int.parse(m.group(i) ?? '0');
    return AppVersion([g(1), g(2), g(3)], g(4));
  }

  @override
  int compareTo(AppVersion o) {
    for (var i = 0; i < 3; i++) {
      final c = parts[i].compareTo(o.parts[i]);
      if (c != 0) return c;
    }
    // A missing build number on either side does not make it "newer".
    if (build == 0 || o.build == 0) return 0;
    return build.compareTo(o.build);
  }

  bool operator >(AppVersion o) => compareTo(o) > 0;
}

/// Checks for a newer release at most once per [interval] (or on demand).
/// A found update stays visible for the rest of the session (see
/// `availableUpdateProvider`).
class UpdateService {
  UpdateService(
    this.db,
    this.source, {
    this._clock = const SystemClock(),
    this.interval = const Duration(hours: 12),
  });

  final AppDatabase db;
  final ReleaseSource source;
  final Clock _clock;
  final Duration interval;

  Future<UserPreferencesRow?> _prefs() =>
      (db.select(db.userPreferences)..limit(1)).getSingleOrNull();

  Future<void> _write(String id, UserPreferencesCompanion c) =>
      (db.update(db.userPreferences)..where((t) => t.id.equals(id))).write(c);

  /// Returns a newer release, or null. With [force] (the Settings button)
  /// the daily limit and a previously skipped version are ignored.
  /// Throws only when [force] is set and the check itself failed.
  Future<ReleaseInfo?> check(
    String currentVersion, {
    bool force = false,
  }) async {
    final p = await _prefs();
    if (p == null) return null;
    final now = _clock.now().toUtc();
    final last = p.lastUpdateCheckAt;
    if (!force && last != null && now.difference(last.toUtc()) < interval) {
      return null;
    }
    ReleaseInfo? r;
    try {
      r = await source.latest();
    } catch (_) {
      if (force) rethrow;
      return null;
    }
    await _write(p.id, UserPreferencesCompanion(lastUpdateCheckAt: Value(now)));
    final cur = AppVersion.tryParse(currentVersion);
    final latest = r == null ? null : AppVersion.tryParse(r.version);
    if (r == null || cur == null || latest == null || !(latest > cur)) {
      return null;
    }
    if (!force && p.skippedUpdateVersion == r.version) return null;
    return r;
  }

  /// "Later": hide this version's banner until a newer one appears.
  Future<void> skip(String version) async {
    final p = await _prefs();
    if (p == null) return;
    await _write(
      p.id,
      UserPreferencesCompanion(skippedUpdateVersion: Value(version)),
    );
  }
}
