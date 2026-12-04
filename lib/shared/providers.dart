import 'dart:async';

import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase, User;

import '../core/config/env.dart';
import '../core/time/clock.dart';
import '../core/utils/date_utils.dart';
import '../database/app_database.dart';
import '../database/outbox.dart';
import '../features/containers/data/container_repository.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/water_log/data/water_log_repository.dart';
import '../services/reminder/notification_gateway.dart';
import '../services/reminder/reminder_engine.dart';
import '../services/reminder/reminder_models.dart';
import '../services/sync/supabase_remote_store.dart';
import '../services/sync/sync_service.dart';
import '../services/update/update_service.dart';
import '../services/usage/supabase_usage_sender.dart';
import '../services/usage/usage_stats_service.dart';

/// Overridden in `main()` with the opened database.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('override'),
);

/// Overridden in `main()` with the platform notification gateway.
final notificationGatewayProvider = Provider<NotificationGateway>(
  (ref) => throw UnimplementedError('override'),
);

final clockProvider = Provider<Clock>((ref) => const SystemClock());

final profileRepositoryProvider = Provider(
  (ref) => ProfileRepository(
    ref.watch(databaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

final waterLogRepositoryProvider = Provider(
  (ref) => WaterLogRepository(
    ref.watch(databaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

final containerRepositoryProvider = Provider(
  (ref) => ContainerRepository(
    ref.watch(databaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

final reminderEngineProvider = Provider(
  (ref) => ReminderEngine(
    db: ref.watch(databaseProvider),
    gateway: ref.watch(notificationGatewayProvider),
    clock: ref.watch(clockProvider),
  ),
);

final outboxProvider = Provider((ref) => Outbox(ref.watch(databaseProvider)));

// ------------------------------------------------------------------ streams

final profileProvider = StreamProvider(
  (ref) => ref.watch(profileRepositoryProvider).watchProfile(),
);

final hydrationSettingsProvider = StreamProvider(
  (ref) => ref.watch(profileRepositoryProvider).watchHydrationSettings(),
);

final scheduleProvider = StreamProvider(
  (ref) => ref.watch(profileRepositoryProvider).watchSchedule(),
);

final preferencesProvider = StreamProvider(
  (ref) => ref.watch(profileRepositoryProvider).watchPreferences(),
);

final containersProvider = StreamProvider(
  (ref) => ref.watch(containerRepositoryProvider).watchAll(),
);

/// Bumped on app resume so data written by the background isolate (when it
/// used its own connection) is re-read.
class RefreshTick extends Notifier<int> {
  @override
  int build() => 0;
  void bump() => state++;
}

final refreshTickProvider = NotifierProvider<RefreshTick, int>(RefreshTick.new);

/// The current local day. Emits a new value at local midnight, which is how
/// the dashboard "resets" — no data is modified.
final todayProvider = StreamProvider<String>((ref) {
  ref.watch(refreshTickProvider);
  final clock = ref.watch(clockProvider);
  final controller = StreamController<String>();
  var current = DayKey.of(clock.now());
  controller.add(current);
  final timer = Timer.periodic(const Duration(seconds: 20), (_) {
    final d = DayKey.of(clock.now());
    if (d != current) {
      current = d;
      controller.add(d);
    }
  });
  ref.onDispose(() {
    timer.cancel();
    controller.close();
  });
  return controller.stream;
});

final dayLogsProvider = StreamProvider.family<List<WaterLogRow>, String>((
  ref,
  day,
) {
  ref.watch(refreshTickProvider);
  return ref.watch(waterLogRepositoryProvider).watchDay(day);
});

final dayEventsProvider = StreamProvider.family<List<ReminderEventRow>, String>(
  (ref, day) {
    ref.watch(refreshTickProvider);
    final db = ref.watch(databaseProvider);
    return (db.select(db.reminderEvents)
          ..where((t) => t.localDate.equals(day))
          ..orderBy([(t) => OrderingTerm.asc(t.slotMinute)]))
        .watch();
  },
);

/// Plans (without touching the OS) to show the next reminder time. Recomputed
/// whenever logs, events or settings change.
final nextReminderProvider = FutureProvider<DateTime?>((ref) async {
  final day = await ref.watch(todayProvider.future);
  await ref.watch(dayLogsProvider(day).future);
  await ref.watch(dayEventsProvider(day).future);
  await ref.watch(scheduleProvider.future);
  await ref.watch(hydrationSettingsProvider.future);
  final plan = await ref.watch(reminderEngineProvider).preview();
  return plan.isEmpty ? null : plan.first.fireAt;
});

/// Open (pending / snoozed) reminder for today, if any — shown on the
/// dashboard with Done / Snooze / Skip buttons.
final openReminderProvider = Provider<ReminderEventRow?>((ref) {
  final day = ref.watch(todayProvider).value;
  if (day == null) return null;
  final events = ref.watch(dayEventsProvider(day)).value ?? const [];
  final open = events
      .where((e) => ReminderStatus.parse(e.status).isOpen)
      .toList();
  return open.isEmpty ? null : open.last;
});

// --------------------------------------------------------------- cloud/auth

final cloudEnabledProvider = Provider<bool>((ref) => Env.isCloudConfigured);

final authUserProvider = StreamProvider<User?>((ref) {
  if (!ref.watch(cloudEnabledProvider)) return Stream.value(null);
  final auth = Supabase.instance.client.auth;
  return auth.onAuthStateChange
      .map((s) => s.session?.user)
      .transform(
        StreamTransformer.fromHandlers(
          handleData: (u, sink) {
            sink.add(u);
          },
        ),
      );
});

final syncServiceProvider = Provider<SyncService?>((ref) {
  if (!ref.watch(cloudEnabledProvider)) return null;
  return SyncService(
    ref.watch(databaseProvider),
    SupabaseRemoteStore(Supabase.instance.client),
    clock: ref.watch(clockProvider),
  );
});

final pendingSyncCountProvider = StreamProvider(
  (ref) => ref.watch(outboxProvider).watchPendingCount(),
);

// ------------------------------------------------ usage stats & updates

/// App version info from the platform (pubspec `version:`).
final appInfoProvider = FutureProvider<PackageInfo>(
  (ref) => PackageInfo.fromPlatform(),
);

final usageStatsServiceProvider = Provider<UsageStatsService>((ref) {
  final cloud = ref.watch(cloudEnabledProvider);
  return UsageStatsService(
    ref.watch(databaseProvider),
    cloud ? SupabaseUsageSender(Supabase.instance.client) : null,
    clock: ref.watch(clockProvider),
  );
});

/// Null where in-app updates don't apply (iOS: App Store only; or turned
/// off with UPDATE_REPO='').
final updateServiceProvider = Provider<UpdateService?>((ref) {
  if (Env.updateRepo.isEmpty ||
      defaultTargetPlatform != TargetPlatform.android) {
    return null;
  }
  return UpdateService(
    ref.watch(databaseProvider),
    GithubReleaseSource(Env.updateRepo),
    clock: ref.watch(clockProvider),
  );
});

/// A newer release found during this session (drives the Home banner).
class AvailableUpdate extends Notifier<ReleaseInfo?> {
  @override
  ReleaseInfo? build() => null;
  void set(ReleaseInfo? r) => state = r;
}

final availableUpdateProvider = NotifierProvider<AvailableUpdate, ReleaseInfo?>(
  AvailableUpdate.new,
);
