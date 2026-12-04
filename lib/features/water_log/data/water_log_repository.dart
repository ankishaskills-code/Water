import 'package:drift/drift.dart';

import '../../../core/time/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../database/app_database.dart';
import '../../../database/outbox.dart';
import 'daily_summary_service.dart';

/// Thrown when an entry looks like an accidental duplicate (same amount
/// logged moments apart, or the same amount at the same minute). Callers may
/// retry with `allowDuplicate: true` after asking the user.
class DuplicateEntryException implements Exception {
  DuplicateEntryException(this.existing);
  final WaterLogRow existing;
  @override
  String toString() => 'DuplicateEntryException(${existing.id})';
}

class WaterLogRepository {
  WaterLogRepository(this.db, {this._clock = const SystemClock()})
    : _outbox = Outbox(db),
      summaries = DailySummaryService(db, clock: _clock);

  final AppDatabase db;
  final Clock _clock;
  final Outbox _outbox;
  final DailySummaryService summaries;

  /// Two identical amounts logged within this window are treated as a
  /// double tap.
  static const duplicateWindow = Duration(seconds: 5);
  static const minAmountMl = 1;
  static const maxAmountMl = 5000;

  Future<String> _profileId() async =>
      (await (db.select(db.profiles)..limit(1)).getSingle()).id;

  /// Adds a water entry. [at] defaults to now; any past instant is allowed
  /// (historical entry). Amounts are always stored in ml.
  Future<WaterLogRow> add({
    required int amountMl,
    DateTime? at,
    String source = 'quick',
    String? containerId,
    String? note,
    String? reminderEventId,
    bool allowDuplicate = false,
  }) async {
    _validate(amountMl);
    final now = _clock.now();
    final when = at ?? now;
    if (when.isAfter(now.add(const Duration(minutes: 1)))) {
      throw ArgumentError('Entries cannot be in the future');
    }
    final profileId = await _profileId();
    final day = DayKey.of(when.toLocal());

    late WaterLogRow row;
    await db.transaction(() async {
      if (!allowDuplicate && reminderEventId == null) {
        final dup = await _findDuplicate(profileId, amountMl, when, at != null);
        if (dup != null) throw DuplicateEntryException(dup);
      }
      final id = Ids.random();
      final ts = now.toUtc();
      await db
          .into(db.waterLogs)
          .insert(
            WaterLogsCompanion.insert(
              id: id,
              profileId: profileId,
              amountMl: amountMl,
              loggedAt: when.toUtc(),
              localDate: day,
              source: Value(source),
              containerId: Value(containerId),
              reminderEventId: Value(reminderEventId),
              note: Value(_clean(note)),
              createdAt: ts,
              updatedAt: ts,
            ),
          );
      row = await (db.select(
        db.waterLogs,
      )..where((t) => t.id.equals(id))).getSingle();
      await _outbox.enqueue(SyncTables.waterLogs, id);
      await summaries.recompute(profileId, day);
    });
    return row;
  }

  Future<WaterLogRow?> _findDuplicate(
    String profileId,
    int amount,
    DateTime when,
    bool explicitTime,
  ) async {
    final window = explicitTime ? const Duration(seconds: 59) : duplicateWindow;
    final from = when.subtract(window).toUtc();
    final to = when.add(window).toUtc();
    return (db.select(db.waterLogs)
          ..where(
            (t) =>
                t.profileId.equals(profileId) &
                t.amountMl.equals(amount) &
                t.deletedAt.isNull() &
                t.loggedAt.isBetweenValues(from, to),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> update(
    String id, {
    required int amountMl,
    required DateTime at,
    String? note,
  }) async {
    _validate(amountMl);
    if (at.isAfter(_clock.now().add(const Duration(minutes: 1)))) {
      throw ArgumentError('Entries cannot be in the future');
    }
    final old = await (db.select(
      db.waterLogs,
    )..where((t) => t.id.equals(id))).getSingle();
    final newDay = DayKey.of(at.toLocal());
    await db.transaction(() async {
      await (db.update(db.waterLogs)..where((t) => t.id.equals(id))).write(
        WaterLogsCompanion(
          amountMl: Value(amountMl),
          loggedAt: Value(at.toUtc()),
          localDate: Value(newDay),
          note: Value(_clean(note)),
          updatedAt: Value(_clock.now().toUtc()),
        ),
      );
      await _outbox.enqueue(SyncTables.waterLogs, id);
      await summaries.recompute(old.profileId, old.localDate);
      if (newDay != old.localDate) {
        await summaries.recompute(old.profileId, newDay);
      }
    });
  }

  /// Soft delete (tombstone) so the deletion syncs to other devices.
  Future<void> delete(String id) async {
    final old = await (db.select(
      db.waterLogs,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (old == null || old.deletedAt != null) return;
    await db.transaction(() async {
      final ts = _clock.now().toUtc();
      await (db.update(db.waterLogs)..where((t) => t.id.equals(id))).write(
        WaterLogsCompanion(deletedAt: Value(ts), updatedAt: Value(ts)),
      );
      await _outbox.enqueue(SyncTables.waterLogs, id);
      // A reminder confirmed with this entry stays "done" (the user did
      // respond), but it no longer points at a live entry.
      await summaries.recompute(old.profileId, old.localDate);
    });
  }

  /// Deletes the most recently *created* entry of today. Returns it, or null
  /// if there is nothing to undo.
  Future<WaterLogRow?> undoLast() async {
    final profileId = await _profileId();
    final today = DayKey.of(_clock.now());
    final last =
        await (db.select(db.waterLogs)
              ..where(
                (t) =>
                    t.profileId.equals(profileId) &
                    t.localDate.equals(today) &
                    t.deletedAt.isNull(),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
              ..limit(1))
            .getSingleOrNull();
    if (last == null) return null;
    await delete(last.id);
    return last;
  }

  Stream<List<WaterLogRow>> watchDay(String day) =>
      (db.select(db.waterLogs)
            ..where((t) => t.localDate.equals(day) & t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.loggedAt)]))
          .watch();

  Future<List<WaterLogRow>> range(String from, String to) =>
      (db.select(db.waterLogs)
            ..where(
              (t) =>
                  t.localDate.isBetweenValues(from, to) & t.deletedAt.isNull(),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.loggedAt)]))
          .get();

  Future<int> totalFor(String day) async {
    final sum = db.waterLogs.amountMl.sum();
    final row =
        await (db.selectOnly(db.waterLogs)
              ..addColumns([sum])
              ..where(
                db.waterLogs.localDate.equals(day) &
                    db.waterLogs.deletedAt.isNull(),
              ))
            .getSingle();
    return row.read(sum) ?? 0;
  }

  void _validate(int ml) {
    if (ml < minAmountMl || ml > maxAmountMl) {
      throw ArgumentError.value(
        ml,
        'amountMl',
        'must be between $minAmountMl and $maxAmountMl ml',
      );
    }
  }

  static String? _clean(String? s) =>
      (s == null || s.trim().isEmpty) ? null : s.trim();
}
