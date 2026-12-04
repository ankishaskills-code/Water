import 'package:drift/drift.dart';

import '../../../core/time/clock.dart';
import '../../../database/app_database.dart';
import '../../../database/outbox.dart';

class ContainerRepository {
  ContainerRepository(this.db, {this._clock = const SystemClock()})
    : _outbox = Outbox(db);

  final AppDatabase db;
  final Clock _clock;
  final Outbox _outbox;

  Stream<List<ContainerRow>> watchAll() =>
      (db.select(db.containers)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.volumeMl),
            ]))
          .watch();

  Future<void> save({
    String? id,
    required String name,
    required String kind,
    required int volumeMl,
  }) async {
    if (name.trim().isEmpty) throw ArgumentError('Name is required');
    if (volumeMl < 10 || volumeMl > 5000) {
      throw ArgumentError('Volume must be 10–5000 ml');
    }
    final now = _clock.now().toUtc();
    if (id == null) {
      final profile = await (db.select(db.profiles)..limit(1)).getSingle();
      final maxOrder = db.containers.sortOrder.max();
      final r = await (db.selectOnly(
        db.containers,
      )..addColumns([maxOrder])).getSingle();
      final newId = Ids.random();
      await db
          .into(db.containers)
          .insert(
            ContainersCompanion.insert(
              id: newId,
              profileId: profile.id,
              name: name.trim(),
              kind: Value(kind),
              volumeMl: volumeMl,
              sortOrder: Value((r.read(maxOrder) ?? 0) + 1),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await _outbox.enqueue(SyncTables.containers, newId);
    } else {
      await (db.update(db.containers)..where((t) => t.id.equals(id))).write(
        ContainersCompanion(
          name: Value(name.trim()),
          kind: Value(kind),
          volumeMl: Value(volumeMl),
          updatedAt: Value(now),
        ),
      );
      await _outbox.enqueue(SyncTables.containers, id);
    }
  }

  Future<void> delete(String id) async {
    final now = _clock.now().toUtc();
    await (db.update(db.containers)..where((t) => t.id.equals(id))).write(
      ContainersCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
    await _outbox.enqueue(SyncTables.containers, id);
  }
}
