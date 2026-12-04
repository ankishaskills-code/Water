import 'package:flutter_test/flutter_test.dart';
import 'package:hydratrack/core/time/clock.dart';
import 'package:hydratrack/database/app_database.dart';
import 'package:hydratrack/features/profile/data/profile_repository.dart';
import 'package:hydratrack/features/water_log/data/water_log_repository.dart';
import 'package:hydratrack/services/reminder/reminder_engine.dart';
import 'package:hydratrack/services/sync/remote_store.dart';
import 'package:hydratrack/services/sync/sync_service.dart';

import '../helpers/fakes.dart';

/// In-memory Postgres stand-in: upsert on conflict keys, and every read is
/// filtered by owner like the RLS policies in the Supabase migration.
class FakeRemote implements RemoteStore {
  final Map<String, List<Map<String, dynamic>>> tables = {};
  bool offline = false;
  String? currentUser;
  int upserts = 0;

  @override
  Future<void> upsert(
    String table,
    List<Map<String, dynamic>> rows, {
    required String onConflict,
  }) async {
    if (offline) throw Exception('SocketException: offline');
    final keys = onConflict.split(',');
    final t = tables.putIfAbsent(table, () => []);
    for (final row in rows) {
      final owner = table == 'profiles' ? row['id'] : row['user_id'];
      if (owner != currentUser) throw Exception('RLS violation');
      upserts++;
      final i = t.indexWhere((r) => keys.every((k) => r[k] == row[k]));
      final stamped = {
        ...row,
        'updated_at':
            row['updated_at'] ?? DateTime.now().toUtc().toIso8601String(),
      };
      if (i < 0) {
        t.add(stamped);
      } else {
        // Server trigger: ignore stale writes (last-write-wins).
        final old = DateTime.parse(t[i]['updated_at'] as String);
        final neu = DateTime.parse(stamped['updated_at'] as String);
        if (!neu.isBefore(old)) t[i] = {...t[i], ...stamped};
      }
    }
  }

  @override
  Future<List<Map<String, dynamic>>> changedSince(
    String table,
    String userId,
    DateTime? since,
  ) async {
    if (offline) throw Exception('SocketException: offline');
    if (userId != currentUser) return const []; // RLS
    final owner = table == 'profiles' ? 'id' : 'user_id';
    return (tables[table] ?? const [])
        .where((r) => r[owner] == userId)
        .where(
          (r) =>
              since == null ||
              DateTime.parse(r['updated_at'] as String).isAfter(since),
        )
        .map((r) => Map<String, dynamic>.from(r))
        .toList();
  }

  @override
  Future<void> deleteAccount() async {
    for (final t in tables.entries) {
      final owner = t.key == 'profiles' ? 'id' : 'user_id';
      t.value.removeWhere((r) => r[owner] == currentUser);
    }
  }
}

class Device {
  Device(this.remote, this.clock) : db = memoryDb(), gw = FakeGateway();
  final FakeRemote remote;
  final FixedClock clock;
  final AppDatabase db;
  final FakeGateway gw;
  late final profiles = ProfileRepository(db, clock: clock);
  late final logs = WaterLogRepository(db, clock: clock);
  late final engine = ReminderEngine(db: db, gateway: gw, clock: clock);
  late final sync = SyncService(db, remote, clock: clock);

  Future<void> signIn(String uid) async {
    await profiles.ensureProfile();
    await profiles.linkRemoteUser(uid);
    await sync.enqueueEverything();
  }

  Future<List<WaterLogRow>> liveLogs() =>
      (db.select(db.waterLogs)..where((t) => t.deletedAt.isNull())).get();
}

void main() {
  late FakeRemote remote;
  late FixedClock clock;

  setUp(() {
    remote = FakeRemote()..currentUser = 'user-1';
    clock = FixedClock(DateTime(2026, 12, 3, 9));
  });

  test(
    'guest data is uploaded after sign-in; re-sync creates no duplicates',
    () async {
      final a = Device(remote, clock);
      await a.profiles.ensureProfile();
      await a.logs.add(amountMl: 250); // logged as a guest, offline
      await a.signIn('user-1');
      final r = await a.sync.syncNow();
      expect(r.failed, 0);
      expect(remote.tables['water_logs']!.length, 1);
      expect(remote.tables['profiles']!.single['id'], 'user-1');
      expect(await a.db.select(a.db.syncQueue).get(), isEmpty);

      await a.sync.enqueueEverything();
      await a.sync.syncNow();
      expect(remote.tables['water_logs']!.length, 1);
      expect(remote.tables['daily_summaries']!.length, 1);
      expect(remote.tables['hydration_settings']!.length, 1);
      await a.db.close();
    },
  );

  test('offline: changes stay queued and upload when back online', () async {
    final a = Device(remote, clock);
    await a.signIn('user-1');
    remote.offline = true;
    await a.logs.add(amountMl: 300);
    final r = await a.sync.push('user-1');
    expect(r.$1, 0);
    final q = await a.db.select(a.db.syncQueue).get();
    expect(q, isNotEmpty);
    expect(q.every((e) => e.attempts == 1 && e.lastError != null), isTrue);

    remote.offline = false;
    await a.sync.syncNow();
    expect(await a.db.select(a.db.syncQueue).get(), isEmpty);
    expect(remote.tables['water_logs']!.single['amount_ml'], 300);
    await a.db.close();
  });

  test('second device receives history, reminders and settings', () async {
    final a = Device(remote, clock);
    await a.signIn('user-1');
    await a.profiles.setTarget(1800, source: 'doctor', doctorNote: 'Dr. K');
    await a.logs.add(amountMl: 500);
    await a.engine.markDone('2026-12-03', 540, amountMl: 200);
    clock.advance(const Duration(seconds: 1));
    await a.sync.syncNow();

    final b = Device(remote, clock);
    await b.profiles.ensureProfile();
    await b.profiles.linkRemoteUser('user-1');
    await b.sync.syncNow(preferRemote: true);

    expect(await b.logs.totalFor('2026-12-03'), 700);
    final hs = await b.profiles.hydrationSettings();
    expect(hs.dailyTargetMl, 1800);
    expect(hs.targetSource, 'doctor');
    final pid = await b.profiles.requireProfileId();
    final ev = await b.engine.event(pid, '2026-12-03', 540);
    expect(ev!.status, 'done');

    // B pushing back (its summaries were recomputed) adds no duplicate rows.
    await b.sync.syncNow();
    expect(remote.tables['reminder_events']!.length, 1);
    expect(remote.tables['daily_summaries']!.length, 1);
    expect(remote.tables['water_logs']!.length, 2);
    await a.db.close();
    await b.db.close();
  });

  test('conflict: last write wins on both sides; deletes propagate', () async {
    final a = Device(remote, clock);
    await a.signIn('user-1');
    final row = await a.logs.add(amountMl: 250);
    await a.sync.syncNow();

    final b = Device(remote, clock);
    await b.profiles.ensureProfile();
    await b.profiles.linkRemoteUser('user-1');
    await b.sync.syncNow(preferRemote: true);

    // A edits at 09:05, B edits later at 09:10.
    clock.current = DateTime(2026, 12, 3, 9, 5);
    await a.logs.update(row.id, amountMl: 300, at: row.loggedAt.toLocal());
    clock.current = DateTime(2026, 12, 3, 9, 10);
    await b.logs.update(row.id, amountMl: 400, at: row.loggedAt.toLocal());
    await b.sync.syncNow();
    await a.sync.syncNow(); // A's older edit must not overwrite B's
    expect(remote.tables['water_logs']!.single['amount_ml'], 400);
    expect((await a.liveLogs()).single.amountMl, 400);

    // Delete on B reaches A.
    clock.current = DateTime(2026, 12, 3, 9, 20);
    await b.logs.delete(row.id);
    await b.sync.syncNow();
    await a.sync.syncNow();
    expect(await a.liveLogs(), isEmpty);
    expect(await a.logs.totalFor('2026-12-03'), 0);
    await a.db.close();
    await b.db.close();
  });

  test('user isolation: another account sees none of user-1 data', () async {
    final a = Device(remote, clock);
    await a.signIn('user-1');
    await a.logs.add(amountMl: 250);
    await a.sync.syncNow();

    remote.currentUser = 'user-2';
    final c = Device(remote, clock);
    await c.profiles.ensureProfile();
    await c.profiles.linkRemoteUser('user-2');
    await c.sync.syncNow(preferRemote: true);
    expect(await c.liveLogs(), isEmpty);

    // And user-2 cannot write rows owned by user-1.
    expect(
      () => remote.upsert('water_logs', [
        {'id': 'x', 'user_id': 'user-1', 'amount_ml': 1},
      ], onConflict: 'id'),
      throwsException,
    );
    await a.db.close();
    await c.db.close();
  });

  test('not signed in → sync is a no-op (guest mode stays local)', () async {
    final a = Device(remote, clock);
    await a.profiles.ensureProfile();
    await a.logs.add(amountMl: 250);
    final r = await a.sync.syncNow();
    expect(r.pushed, 0);
    expect(remote.tables, isEmpty);
    await a.db.close();
  });

  test('account deletion removes cloud rows for that user only', () async {
    final a = Device(remote, clock);
    await a.signIn('user-1');
    await a.logs.add(amountMl: 250);
    await a.sync.syncNow();
    await remote.deleteAccount();
    expect(remote.tables['water_logs'], isEmpty);
    await a.db.wipe();
    expect(await a.db.select(a.db.waterLogs).get(), isEmpty);
    expect(await a.db.select(a.db.profiles).get(), isEmpty);
    await a.db.close();
  });
}
