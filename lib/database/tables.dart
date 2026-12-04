import 'package:drift/drift.dart';

/// Local SQLite schema. Table and column names mirror the Supabase schema in
/// `supabase/migrations` so rows can be synchronised 1:1. All primary keys are
/// client-generated UUIDs, which makes uploads idempotent (upsert by id).
///
/// Every syncable table carries `updated_at` (used for last-write-wins
/// conflict resolution) and, where rows can be removed, a `deleted_at`
/// tombstone so deletions propagate to other devices.

@DataClassName('ProfileRow')
class Profiles extends Table {
  TextColumn get id => text()();
  TextColumn get remoteUserId => text().nullable()();
  TextColumn get displayName => text().nullable()();
  IntColumn get age => integer().nullable()();
  RealColumn get weightKg => real().nullable()();
  TextColumn get country => text().nullable()();
  TextColumn get timeZone => text().nullable()();
  BoolColumn get isGuest => boolean().withDefault(const Constant(true))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('HydrationSettingsRow')
class HydrationSettings extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().references(Profiles, #id)();
  IntColumn get dailyTargetMl => integer()();

  /// `manual` | `doctor` | `default`. A `doctor` target is never changed by
  /// the app automatically.
  TextColumn get targetSource => text().withDefault(const Constant('manual'))();
  TextColumn get doctorNote => text().nullable()();

  /// Amount logged when the user taps DONE directly on a notification.
  IntColumn get reminderAmountMl =>
      integer().withDefault(const Constant(250))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {profileId},
  ];
}

@DataClassName('ReminderScheduleRow')
class ReminderSchedules extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().references(Profiles, #id)();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  IntColumn get startMinute => integer().withDefault(const Constant(480))();
  IntColumn get endMinute => integer().withDefault(const Constant(1320))();
  IntColumn get intervalMinutes => integer().withDefault(const Constant(60))();
  BoolColumn get repeatUntilDone =>
      boolean().withDefault(const Constant(true))();
  IntColumn get repeatIntervalMinutes =>
      integer().withDefault(const Constant(10))();
  IntColumn get maxRepeatCount => integer().withDefault(const Constant(3))();
  IntColumn get snoozeMinutes => integer().withDefault(const Constant(10))();
  BoolColumn get quietEnabled => boolean().withDefault(const Constant(false))();
  IntColumn get quietStartMinute =>
      integer().withDefault(const Constant(780))();
  IntColumn get quietEndMinute => integer().withDefault(const Constant(840))();

  /// `same` | `custom` | `off`
  TextColumn get weekendMode => text().withDefault(const Constant('same'))();
  IntColumn get weekendStartMinute =>
      integer().withDefault(const Constant(540))();
  IntColumn get weekendEndMinute =>
      integer().withDefault(const Constant(1320))();

  /// Comma separated ISO weekdays (1 = Monday … 7 = Sunday).
  TextColumn get weekendDays => text().withDefault(const Constant('6,7'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {profileId},
  ];
}

@DataClassName('ContainerRow')
class Containers extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get name => text()();

  /// `glass` | `bottle` | `cup`
  TextColumn get kind => text().withDefault(const Constant('glass'))();
  IntColumn get volumeMl => integer()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WaterLogRow')
class WaterLogs extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().references(Profiles, #id)();
  IntColumn get amountMl => integer()();

  /// Instant of drinking (UTC).
  DateTimeColumn get loggedAt => dateTime()();

  /// Local calendar day (yyyy-MM-dd) the entry counts towards.
  TextColumn get localDate => text()();

  /// `quick` | `custom` | `container` | `reminder` | `historical`
  TextColumn get source => text().withDefault(const Constant('quick'))();
  TextColumn get containerId => text().nullable()();

  /// Set when logged through a reminder's DONE action. Unique: one reminder
  /// can never produce two water entries.
  TextColumn get reminderEventId => text().nullable().unique()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ReminderEventRow')
class ReminderEvents extends Table {
  /// Deterministic UUIDv5 of (profileId, localDate, slotMinute) — the same
  /// slot always maps to the same row, in every isolate and on every device.
  TextColumn get id => text()();
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get localDate => text()();
  IntColumn get slotMinute => integer()();
  DateTimeColumn get scheduledAt => dateTime()();

  /// `pending` | `snoozed` | `done` | `skipped` | `missed` | `goal_reached`
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get actedAt => dateTime().nullable()();
  IntColumn get snoozeCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get snoozedUntil => dateTime().nullable()();
  TextColumn get waterLogId => text().nullable()();
  IntColumn get amountMl => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {profileId, localDate, slotMinute},
  ];
}

@DataClassName('DailySummaryRow')
class DailySummaries extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().references(Profiles, #id)();
  TextColumn get localDate => text()();
  IntColumn get totalMl => integer().withDefault(const Constant(0))();

  /// Target in force on that day — changing today's target never rewrites
  /// history.
  IntColumn get targetMl => integer()();
  IntColumn get entryCount => integer().withDefault(const Constant(0))();
  IntColumn get remindersDone => integer().withDefault(const Constant(0))();
  IntColumn get remindersSkipped => integer().withDefault(const Constant(0))();
  IntColumn get remindersMissed => integer().withDefault(const Constant(0))();
  BoolColumn get goalMet => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {profileId, localDate},
  ];
}

@DataClassName('UserPreferencesRow')
class UserPreferences extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().references(Profiles, #id)();

  /// `system` | `light` | `dark`
  TextColumn get themeMode => text().withDefault(const Constant('system'))();

  /// `system` | `en` | `hi`
  TextColumn get localeCode => text().withDefault(const Constant('system'))();
  BoolColumn get use24h => boolean().withDefault(const Constant(false))();
  BoolColumn get permissionGuideSeen =>
      boolean().withDefault(const Constant(false))();
  TextColumn get lastReconciledDate => text().nullable()();
  DateTimeColumn get lastPulledAt => dateTime().nullable()();

  // ---- Device-local only (never synced) -------------------------------

  /// User consent for the anonymous daily usage ping.
  BoolColumn get shareUsageStats =>
      boolean().withDefault(const Constant(true))();

  /// Random id used only for the anonymous ping; not linked to the profile
  /// or account. Cleared (and a new one made) when the user opts out.
  TextColumn get installId => text().nullable()();

  /// Local date (yyyy-MM-dd) of the last successful usage ping.
  TextColumn get lastPingDate => text().nullable()();
  DateTimeColumn get lastUpdateCheckAt => dateTime().nullable()();

  /// Release the user chose to ignore ("Later").
  TextColumn get skippedUpdateVersion => text().nullable()();

  /// Android: alarm tone chosen by the user (content URI) and its display
  /// name. Null means the phone's default alarm tone. Device-specific, so
  /// never synced.
  TextColumn get alarmSoundUri => text().nullable()();
  TextColumn get alarmSoundName => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {profileId},
  ];
}

/// Outbox of local changes waiting to be uploaded. One row per entity: a
/// second change to the same row before sync simply refreshes the entry.
@DataClassName('SyncQueueRow')
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityTable => text()();
  TextColumn get rowId => text()();
  DateTimeColumn get queuedAt => dateTime()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {entityTable, rowId},
  ];
}
