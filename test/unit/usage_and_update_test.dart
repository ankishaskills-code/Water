import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydratrack/core/time/clock.dart';
import 'package:hydratrack/database/app_database.dart';
import 'package:hydratrack/features/profile/data/profile_repository.dart';
import 'package:hydratrack/features/water_log/data/water_log_repository.dart';
import 'package:hydratrack/notifications/local_notification_gateway.dart';
import 'package:hydratrack/services/update/update_service.dart';
import 'package:hydratrack/services/usage/usage_stats_service.dart';

import '../helpers/fakes.dart';

class FakeSender implements UsageStatsSender {
  final List<UsagePing> sent = [];
  final List<String> forgotten = [];
  bool offline = false;

  @override
  Future<void> send(UsagePing ping) async {
    if (offline) throw Exception('offline');
    sent.add(ping);
  }

  @override
  Future<void> forget(String installId) async {
    if (offline) throw Exception('offline');
    forgotten.add(installId);
  }
}

class FakeReleases implements ReleaseSource {
  ReleaseInfo? release;
  bool fail = false;
  int calls = 0;

  @override
  Future<ReleaseInfo?> latest() async {
    calls++;
    if (fail) throw Exception('network');
    return release;
  }
}

ReleaseInfo rel(String v) => ReleaseInfo(
  version: v,
  pageUrl: 'https://github.com/o/r/releases/tag/v$v',
  apkUrl: 'https://github.com/o/r/releases/download/v$v/app.apk',
);

void main() {
  late AppDatabase db;
  late FixedClock clock;

  setUp(() async {
    db = memoryDb();
    clock = FixedClock(DateTime(2026, 12, 4, 9));
    await ProfileRepository(db, clock: clock).ensureProfile();
  });
  tearDown(() => db.close());

  Future<UserPreferencesRow> prefs() =>
      (db.select(db.userPreferences)..limit(1)).getSingle();

  group('anonymous usage stats', () {
    test(
      'one ping per day with a stable random id, no personal data',
      () async {
        final s = FakeSender();
        final svc = UsageStatsService(db, s, clock: clock);
        Future<bool> ping() => svc.maybePing(
          platform: 'android',
          appVersion: '1.0.0',
          locale: 'hi',
          country: 'in',
        );
        expect(await ping(), isTrue);
        expect(await ping(), isFalse, reason: 'same day');
        clock.current = DateTime(2026, 12, 5, 8);
        expect(await ping(), isTrue);
        expect(s.sent.length, 2);
        expect(s.sent[0].installId, s.sent[1].installId);
        expect(s.sent[0].country, 'IN');
        final pid = (await db.select(db.profiles).getSingle()).id;
        expect(s.sent[0].installId, isNot(pid), reason: 'not the profile id');
        expect(s.sent[0].toParams().keys, {
          'p_install_id',
          'p_platform',
          'p_app_version',
          'p_locale',
          'p_country',
        });
      },
    );

    test('offline: not marked as sent, retried later the same day', () async {
      final s = FakeSender()..offline = true;
      final svc = UsageStatsService(db, s, clock: clock);
      expect(
        await svc.maybePing(platform: 'android', appVersion: '1'),
        isFalse,
      );
      s.offline = false;
      expect(await svc.maybePing(platform: 'android', appVersion: '1'), isTrue);
      expect(s.sent.length, 1);
    });

    test('opt-out stops pings and asks the server to forget the id', () async {
      final s = FakeSender();
      final svc = UsageStatsService(db, s, clock: clock);
      await svc.maybePing(platform: 'android', appVersion: '1');
      final id = s.sent.single.installId;
      await svc.setEnabled(false);
      expect(s.forgotten, [id]);
      expect((await prefs()).installId, isNull);
      clock.current = DateTime(2026, 12, 6, 9);
      expect(
        await svc.maybePing(platform: 'android', appVersion: '1'),
        isFalse,
      );

      await svc.setEnabled(true);
      expect(await svc.maybePing(platform: 'android', appVersion: '1'), isTrue);
      expect(s.sent.last.installId, isNot(id), reason: 'fresh id');
    });

    test('no backend configured → nothing sent, nothing stored', () async {
      final svc = UsageStatsService(db, null, clock: clock);
      expect(
        await svc.maybePing(platform: 'android', appVersion: '1'),
        isFalse,
      );
      expect((await prefs()).installId, isNull);
    });

    test('local-only columns do not enter the sync queue', () async {
      final svc = UsageStatsService(db, FakeSender(), clock: clock);
      final before = await db.select(db.syncQueue).get();
      await svc.maybePing(platform: 'android', appVersion: '1');
      await svc.setEnabled(false);
      await ProfileRepository(
        db,
        clock: clock,
      ).setAlarmSound('content://x', 'X');
      expect((await db.select(db.syncQueue).get()).length, before.length);
    });
  });

  group('update checks', () {
    test('version comparison', () {
      AppVersion v(String s) => AppVersion.tryParse(s)!;
      expect(v('1.0.1') > v('1.0.0'), isTrue);
      expect(v('v1.10.0') > v('1.9.9'), isTrue);
      expect(v('1.0.0+3') > v('1.0.0+2'), isTrue);
      expect(v('1.0.0') > v('1.0.0+5'), isFalse);
      expect(v('1.0') > v('1.0.0'), isFalse);
      expect(AppVersion.tryParse('latest'), isNull);
    });

    test('newer release found; same or older ignored', () async {
      final src = FakeReleases()..release = rel('1.0.1');
      final svc = UpdateService(db, src, clock: clock);
      expect((await svc.check('1.0.0'))!.version, '1.0.1');
      expect(await svc.check('1.0.1', force: true), isNull);
      expect(await svc.check('1.2.0', force: true), isNull);
    });

    test('checks at most every 12 hours unless forced', () async {
      final src = FakeReleases();
      final svc = UpdateService(db, src, clock: clock);
      await svc.check('1.0.0');
      clock.advance(const Duration(hours: 3));
      await svc.check('1.0.0');
      expect(src.calls, 1);
      await svc.check('1.0.0', force: true);
      expect(src.calls, 2);
      clock.advance(const Duration(hours: 13));
      await svc.check('1.0.0');
      expect(src.calls, 3);
    });

    test('"Later" hides that version until a newer one appears', () async {
      final src = FakeReleases()..release = rel('1.0.1');
      final svc = UpdateService(db, src, clock: clock, interval: Duration.zero);
      await svc.skip('1.0.1');
      expect(await svc.check('1.0.0'), isNull);
      expect(await svc.check('1.0.0', force: true), isNotNull);
      src.release = rel('1.0.2');
      expect((await svc.check('1.0.0'))!.version, '1.0.2');
    });

    test(
      'network failure: silent in background, reported when forced',
      () async {
        final src = FakeReleases()..fail = true;
        final svc = UpdateService(db, src, clock: clock);
        expect(await svc.check('1.0.0'), isNull);
        expect(() => svc.check('1.0.0', force: true), throwsException);
      },
    );

    test('GitHub release JSON parsing', () {
      final r = GithubReleaseSource.parse({
        'tag_name': 'v1.2.0',
        'html_url': 'https://github.com/o/r/releases/tag/v1.2.0',
        'body': 'Fixes',
        'draft': false,
        'prerelease': false,
        'assets': [
          {'name': 'notes.txt', 'browser_download_url': 'x'},
          {
            'name': 'HydraTrack-1.2.0.apk',
            'browser_download_url': 'https://github.com/o/r/a.apk',
          },
        ],
      })!;
      expect(r.version, '1.2.0');
      expect(r.downloadUrl, 'https://github.com/o/r/a.apk');
      expect(
        GithubReleaseSource.parse({'tag_name': 'v2.0.0', 'prerelease': true}),
        isNull,
      );
      expect(GithubReleaseSource.parse({'tag_name': 'nightly'}), isNull);
    });
  });

  test(
    'upgrade from a v1 database (app 1.0.0) keeps data, adds columns',
    () async {
      final dir = Directory.systemTemp.createTempSync('hydra_mig');
      final file = File('${dir.path}/db.sqlite');
      // Build a v1-shaped database: current schema minus the v2 columns.
      var v1 = AppDatabase(NativeDatabase(file));
      await ProfileRepository(v1, clock: clock).ensureProfile();
      await WaterLogRepository(v1, clock: clock).add(amountMl: 300);
      for (final c in [
        'share_usage_stats',
        'install_id',
        'last_ping_date',
        'last_update_check_at',
        'skipped_update_version',
        'alarm_sound_uri',
        'alarm_sound_name',
      ]) {
        await v1.customStatement('ALTER TABLE user_preferences DROP COLUMN $c');
      }
      await v1.customStatement('PRAGMA user_version = 1');
      await v1.close();

      final v2 = AppDatabase(NativeDatabase(file));
      final p = await (v2.select(v2.userPreferences)..limit(1)).getSingle();
      expect(p.shareUsageStats, isTrue);
      expect(p.installId, isNull);
      expect(p.alarmSoundUri, isNull, reason: 'v3 column added');
      expect(
        await WaterLogRepository(v2, clock: clock).totalFor('2026-12-04'),
        300,
      );
      await v2.close();
      dir.deleteSync(recursive: true);
    },
  );

  test('alarm channel per tone: stable, default keeps the old channel', () {
    String ch(String? u) => ReminderActions.channelFor(u);
    expect(ch(null), 'hydration_alarms');
    expect(ch(ReminderActions.defaultSound), 'hydration_alarms');
    expect(
      ch('content://media/internal/audio/7'),
      ch('content://media/internal/audio/7'),
    );
    expect(
      ch('content://media/internal/audio/7'),
      isNot(ch('content://media/internal/audio/8')),
    );
    expect(
      ch('content://media/internal/audio/7'),
      startsWith('hydration_alarms_'),
    );
  });
}
