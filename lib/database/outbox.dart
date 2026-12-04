import 'package:drift/drift.dart';

import 'app_database.dart';

/// Records that a local row changed and must be uploaded. Coalesces: a row
/// already in the queue is just re-stamped, so the queue never grows with
/// duplicates for the same record.
class Outbox {
  Outbox(this.db);
  final AppDatabase db;

  Future<void> enqueue(String table, String rowId) {
    return db
        .into(db.syncQueue)
        .insert(
          SyncQueueCompanion.insert(
            entityTable: table,
            rowId: rowId,
            queuedAt: DateTime.now(),
          ),
          onConflict: DoUpdate(
            (_) => SyncQueueCompanion(
              queuedAt: Value(DateTime.now()),
              attempts: const Value(0),
              lastError: const Value(null),
            ),
            target: [db.syncQueue.entityTable, db.syncQueue.rowId],
          ),
        );
  }

  Future<int> pendingCount() async {
    final c = db.syncQueue.id.count();
    final row = await (db.selectOnly(
      db.syncQueue,
    )..addColumns([c])).getSingle();
    return row.read(c) ?? 0;
  }

  Stream<int> watchPendingCount() {
    final c = db.syncQueue.id.count();
    return (db.selectOnly(
      db.syncQueue,
    )..addColumns([c])).watchSingle().map((r) => r.read(c) ?? 0);
  }
}

class SyncTables {
  SyncTables._();
  static const profiles = 'profiles';
  static const hydrationSettings = 'hydration_settings';
  static const reminderSchedules = 'reminder_schedules';
  static const containers = 'containers';
  static const waterLogs = 'water_logs';
  static const reminderEvents = 'reminder_events';
  static const dailySummaries = 'daily_summaries';
  static const userPreferences = 'user_preferences';
}
