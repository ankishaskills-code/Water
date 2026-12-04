import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

import 'tables.dart';

part 'app_database.g.dart';

const _uuid = Uuid();

/// Namespace for deterministic (v5) ids so the same logical record gets the
/// same id in every isolate and on every device.
const _hydraNamespace = '6f1c2b0e-6a43-4f7e-9d1e-2c7b1a9a4f10';

class Ids {
  Ids._();
  static String random() => _uuid.v4();

  static String reminderEvent(String profileId, String day, int slotMinute) =>
      _uuid.v5(_hydraNamespace, 'reminder:$profileId:$day:$slotMinute');

  static String dailySummary(String profileId, String day) =>
      _uuid.v5(_hydraNamespace, 'summary:$profileId:$day');
}

@DriftDatabase(
  tables: [
    Profiles,
    HydrationSettings,
    ReminderSchedules,
    Containers,
    WaterLogs,
    ReminderEvents,
    DailySummaries,
    UserPreferences,
    SyncQueue,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens the on-device database. `shareAcrossIsolates` lets the
  /// notification-action background isolate talk to the same connection as
  /// the UI when the app is alive, so the dashboard updates instantly.
  factory AppDatabase.open() => AppDatabase(
    driftDatabase(
      name: 'hydratrack',
      native: const DriftNativeOptions(shareAcrossIsolates: true),
    ),
  );

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      for (final sql in _indexes) {
        await customStatement(sql);
      }
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // v2: anonymous usage stats consent + update checker state.
        await m.addColumn(userPreferences, userPreferences.shareUsageStats);
        await m.addColumn(userPreferences, userPreferences.installId);
        await m.addColumn(userPreferences, userPreferences.lastPingDate);
        await m.addColumn(userPreferences, userPreferences.lastUpdateCheckAt);
        await m.addColumn(
          userPreferences,
          userPreferences.skippedUpdateVersion,
        );
      }
      if (from < 3) {
        // v3: user-selected alarm tone (device-local).
        await m.addColumn(userPreferences, userPreferences.alarmSoundUri);
        await m.addColumn(userPreferences, userPreferences.alarmSoundName);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static const _indexes = [
    'CREATE INDEX IF NOT EXISTS idx_water_logs_day ON water_logs (profile_id, local_date)',
    'CREATE INDEX IF NOT EXISTS idx_water_logs_logged_at ON water_logs (logged_at)',
    'CREATE INDEX IF NOT EXISTS idx_reminder_events_day ON reminder_events (profile_id, local_date)',
    'CREATE INDEX IF NOT EXISTS idx_reminder_events_status ON reminder_events (status)',
    'CREATE INDEX IF NOT EXISTS idx_daily_summaries_day ON daily_summaries (profile_id, local_date)',
  ];

  /// Removes every row (used by account deletion / "erase local data").
  Future<void> wipe() => transaction(() async {
    for (final t in allTables.toList().reversed) {
      await delete(t).go();
    }
  });
}
