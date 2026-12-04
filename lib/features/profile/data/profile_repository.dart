import 'package:drift/drift.dart';

import '../../../core/time/clock.dart';
import '../../../database/app_database.dart';
import '../../../database/outbox.dart';

/// Everything about "who the user is and how they want the app to behave":
/// profile, hydration target, reminder schedule and app preferences.
///
/// HydraTrack keeps exactly one local profile. It starts as a guest profile
/// and is linked to a Supabase user if/when the user signs in, so guest data
/// is never lost.
class ProfileRepository {
  ProfileRepository(this.db, {this._clock = const SystemClock()})
    : _outbox = Outbox(db);

  final AppDatabase db;
  final Clock _clock;
  final Outbox _outbox;

  static const defaultTargetMl = 2000;

  static const defaultContainers = <(String, String, int)>[
    ('Small Glass', 'glass', 150),
    ('Regular Glass', 'glass', 200),
    ('Large Glass', 'glass', 300),
    ('Bottle', 'bottle', 500),
  ];

  Future<ProfileRow?> currentProfile() =>
      (db.select(db.profiles)..limit(1)).getSingleOrNull();

  Stream<ProfileRow?> watchProfile() =>
      (db.select(db.profiles)..limit(1)).watchSingleOrNull();

  /// Returns the local profile id, creating a guest profile with sensible
  /// defaults on first launch. Idempotent.
  Future<String> ensureProfile() async {
    final existing = await currentProfile();
    if (existing != null) return existing.id;
    final now = _clock.now().toUtc();
    final id = Ids.random();
    await db.transaction(() async {
      await db
          .into(db.profiles)
          .insert(
            ProfilesCompanion.insert(id: id, createdAt: now, updatedAt: now),
          );
      await db
          .into(db.hydrationSettings)
          .insert(
            HydrationSettingsCompanion.insert(
              id: Ids.random(),
              profileId: id,
              dailyTargetMl: defaultTargetMl,
              targetSource: const Value('default'),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db
          .into(db.reminderSchedules)
          .insert(
            ReminderSchedulesCompanion.insert(
              id: Ids.random(),
              profileId: id,
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db
          .into(db.userPreferences)
          .insert(
            UserPreferencesCompanion.insert(
              id: Ids.random(),
              profileId: id,
              createdAt: now,
              updatedAt: now,
            ),
          );
      var order = 0;
      for (final (name, kind, ml) in defaultContainers) {
        await db
            .into(db.containers)
            .insert(
              ContainersCompanion.insert(
                id: Ids.random(),
                profileId: id,
                name: name,
                kind: Value(kind),
                volumeMl: ml,
                sortOrder: Value(order++),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    });
    return id;
  }

  Future<String> requireProfileId() async => (await currentProfile())!.id;

  Future<void> updateProfile({
    required String? displayName,
    required int? age,
    required double? weightKg,
    required String? country,
    required String? timeZone,
  }) async {
    final p = await currentProfile();
    if (p == null) return;
    await (db.update(db.profiles)..where((t) => t.id.equals(p.id))).write(
      ProfilesCompanion(
        displayName: Value(_blankToNull(displayName)),
        age: Value(age),
        weightKg: Value(weightKg),
        country: Value(_blankToNull(country)),
        timeZone: Value(_blankToNull(timeZone)),
        updatedAt: Value(_clock.now().toUtc()),
      ),
    );
    await _outbox.enqueue(SyncTables.profiles, p.id);
  }

  Future<void> setTimeZone(String tz) async {
    final p = await currentProfile();
    if (p == null || p.timeZone == tz) return;
    await (db.update(db.profiles)..where((t) => t.id.equals(p.id))).write(
      ProfilesCompanion(
        timeZone: Value(tz),
        updatedAt: Value(_clock.now().toUtc()),
      ),
    );
    await _outbox.enqueue(SyncTables.profiles, p.id);
  }

  Future<void> completeOnboarding() async {
    final p = await currentProfile();
    if (p == null) return;
    await (db.update(db.profiles)..where((t) => t.id.equals(p.id))).write(
      ProfilesCompanion(
        onboardingCompleted: const Value(true),
        updatedAt: Value(_clock.now().toUtc()),
      ),
    );
    await _outbox.enqueue(SyncTables.profiles, p.id);
  }

  Future<void> linkRemoteUser(String? remoteUserId) async {
    final p = await currentProfile();
    if (p == null) return;
    await (db.update(db.profiles)..where((t) => t.id.equals(p.id))).write(
      ProfilesCompanion(
        remoteUserId: Value(remoteUserId),
        isGuest: Value(remoteUserId == null),
        updatedAt: Value(_clock.now().toUtc()),
      ),
    );
  }

  // ---------------------------------------------------------------- target

  Future<HydrationSettingsRow> hydrationSettings() async {
    final id = await requireProfileId();
    return (db.select(
      db.hydrationSettings,
    )..where((t) => t.profileId.equals(id))).getSingle();
  }

  Stream<HydrationSettingsRow?> watchHydrationSettings() =>
      (db.select(db.hydrationSettings)..limit(1)).watchSingleOrNull();

  /// Sets the daily target. [source] `doctor` marks a prescribed target; the
  /// app never recalculates or overrides it.
  Future<void> setTarget(
    int targetMl, {
    required String source,
    String? doctorNote,
  }) async {
    if (targetMl < 250 || targetMl > 10000) {
      throw ArgumentError.value(targetMl, 'targetMl', 'must be 250–10000 ml');
    }
    final s = await hydrationSettings();
    await (db.update(
      db.hydrationSettings,
    )..where((t) => t.id.equals(s.id))).write(
      HydrationSettingsCompanion(
        dailyTargetMl: Value(targetMl),
        targetSource: Value(source),
        doctorNote: Value(source == 'doctor' ? doctorNote : null),
        updatedAt: Value(_clock.now().toUtc()),
      ),
    );
    await _outbox.enqueue(SyncTables.hydrationSettings, s.id);
  }

  Future<void> setReminderAmount(int ml) async {
    final s = await hydrationSettings();
    await (db.update(
      db.hydrationSettings,
    )..where((t) => t.id.equals(s.id))).write(
      HydrationSettingsCompanion(
        reminderAmountMl: Value(ml.clamp(10, 3000)),
        updatedAt: Value(_clock.now().toUtc()),
      ),
    );
    await _outbox.enqueue(SyncTables.hydrationSettings, s.id);
  }

  // ------------------------------------------------------------- schedule

  Future<ReminderScheduleRow> schedule() async {
    final id = await requireProfileId();
    return (db.select(
      db.reminderSchedules,
    )..where((t) => t.profileId.equals(id))).getSingle();
  }

  Stream<ReminderScheduleRow?> watchSchedule() =>
      (db.select(db.reminderSchedules)..limit(1)).watchSingleOrNull();

  Future<void> saveSchedule(ReminderSchedulesCompanion changes) async {
    final s = await schedule();
    await (db.update(db.reminderSchedules)..where((t) => t.id.equals(s.id)))
        .write(changes.copyWith(updatedAt: Value(_clock.now().toUtc())));
    await _outbox.enqueue(SyncTables.reminderSchedules, s.id);
  }

  // ---------------------------------------------------------- preferences

  Future<UserPreferencesRow> preferences() async {
    final id = await requireProfileId();
    return (db.select(
      db.userPreferences,
    )..where((t) => t.profileId.equals(id))).getSingle();
  }

  Stream<UserPreferencesRow?> watchPreferences() =>
      (db.select(db.userPreferences)..limit(1)).watchSingleOrNull();

  Future<void> savePreferences(
    UserPreferencesCompanion changes, {
    bool sync = true,
  }) async {
    final p = await preferences();
    await (db.update(db.userPreferences)..where((t) => t.id.equals(p.id)))
        .write(changes.copyWith(updatedAt: Value(_clock.now().toUtc())));
    if (sync) await _outbox.enqueue(SyncTables.userPreferences, p.id);
  }

  /// Device-local alarm tone (null = phone default). Not synced: a sound
  /// URI only means something on this phone.
  Future<void> setAlarmSound(String? uri, String? name) async {
    final p = await preferences();
    await (db.update(
      db.userPreferences,
    )..where((t) => t.id.equals(p.id))).write(
      UserPreferencesCompanion(
        alarmSoundUri: Value(uri),
        alarmSoundName: Value(uri == null ? null : name),
      ),
    );
  }

  static String? _blankToNull(String? s) =>
      (s == null || s.trim().isEmpty) ? null : s.trim();
}
