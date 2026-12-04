// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles
    with TableInfo<$ProfilesTable, ProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remoteUserIdMeta = const VerificationMeta(
    'remoteUserId',
  );
  @override
  late final GeneratedColumn<String> remoteUserId = GeneratedColumn<String>(
    'remote_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeZoneMeta = const VerificationMeta(
    'timeZone',
  );
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
    'time_zone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isGuestMeta = const VerificationMeta(
    'isGuest',
  );
  @override
  late final GeneratedColumn<bool> isGuest = GeneratedColumn<bool>(
    'is_guest',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_guest" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    remoteUserId,
    displayName,
    age,
    weightKg,
    country,
    timeZone,
    isGuest,
    onboardingCompleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('remote_user_id')) {
      context.handle(
        _remoteUserIdMeta,
        remoteUserId.isAcceptableOrUnknown(
          data['remote_user_id']!,
          _remoteUserIdMeta,
        ),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    }
    if (data.containsKey('time_zone')) {
      context.handle(
        _timeZoneMeta,
        timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta),
      );
    }
    if (data.containsKey('is_guest')) {
      context.handle(
        _isGuestMeta,
        isGuest.isAcceptableOrUnknown(data['is_guest']!, _isGuestMeta),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      remoteUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_user_id'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      ),
      timeZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_zone'],
      ),
      isGuest: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_guest'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class ProfileRow extends DataClass implements Insertable<ProfileRow> {
  final String id;
  final String? remoteUserId;
  final String? displayName;
  final int? age;
  final double? weightKg;
  final String? country;
  final String? timeZone;
  final bool isGuest;
  final bool onboardingCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ProfileRow({
    required this.id,
    this.remoteUserId,
    this.displayName,
    this.age,
    this.weightKg,
    this.country,
    this.timeZone,
    required this.isGuest,
    required this.onboardingCompleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || remoteUserId != null) {
      map['remote_user_id'] = Variable<String>(remoteUserId);
    }
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || country != null) {
      map['country'] = Variable<String>(country);
    }
    if (!nullToAbsent || timeZone != null) {
      map['time_zone'] = Variable<String>(timeZone);
    }
    map['is_guest'] = Variable<bool>(isGuest);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      remoteUserId: remoteUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteUserId),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      country: country == null && nullToAbsent
          ? const Value.absent()
          : Value(country),
      timeZone: timeZone == null && nullToAbsent
          ? const Value.absent()
          : Value(timeZone),
      isGuest: Value(isGuest),
      onboardingCompleted: Value(onboardingCompleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileRow(
      id: serializer.fromJson<String>(json['id']),
      remoteUserId: serializer.fromJson<String?>(json['remoteUserId']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      age: serializer.fromJson<int?>(json['age']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      country: serializer.fromJson<String?>(json['country']),
      timeZone: serializer.fromJson<String?>(json['timeZone']),
      isGuest: serializer.fromJson<bool>(json['isGuest']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'remoteUserId': serializer.toJson<String?>(remoteUserId),
      'displayName': serializer.toJson<String?>(displayName),
      'age': serializer.toJson<int?>(age),
      'weightKg': serializer.toJson<double?>(weightKg),
      'country': serializer.toJson<String?>(country),
      'timeZone': serializer.toJson<String?>(timeZone),
      'isGuest': serializer.toJson<bool>(isGuest),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProfileRow copyWith({
    String? id,
    Value<String?> remoteUserId = const Value.absent(),
    Value<String?> displayName = const Value.absent(),
    Value<int?> age = const Value.absent(),
    Value<double?> weightKg = const Value.absent(),
    Value<String?> country = const Value.absent(),
    Value<String?> timeZone = const Value.absent(),
    bool? isGuest,
    bool? onboardingCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ProfileRow(
    id: id ?? this.id,
    remoteUserId: remoteUserId.present ? remoteUserId.value : this.remoteUserId,
    displayName: displayName.present ? displayName.value : this.displayName,
    age: age.present ? age.value : this.age,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    country: country.present ? country.value : this.country,
    timeZone: timeZone.present ? timeZone.value : this.timeZone,
    isGuest: isGuest ?? this.isGuest,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProfileRow copyWithCompanion(ProfilesCompanion data) {
    return ProfileRow(
      id: data.id.present ? data.id.value : this.id,
      remoteUserId: data.remoteUserId.present
          ? data.remoteUserId.value
          : this.remoteUserId,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      age: data.age.present ? data.age.value : this.age,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      country: data.country.present ? data.country.value : this.country,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      isGuest: data.isGuest.present ? data.isGuest.value : this.isGuest,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileRow(')
          ..write('id: $id, ')
          ..write('remoteUserId: $remoteUserId, ')
          ..write('displayName: $displayName, ')
          ..write('age: $age, ')
          ..write('weightKg: $weightKg, ')
          ..write('country: $country, ')
          ..write('timeZone: $timeZone, ')
          ..write('isGuest: $isGuest, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    remoteUserId,
    displayName,
    age,
    weightKg,
    country,
    timeZone,
    isGuest,
    onboardingCompleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileRow &&
          other.id == this.id &&
          other.remoteUserId == this.remoteUserId &&
          other.displayName == this.displayName &&
          other.age == this.age &&
          other.weightKg == this.weightKg &&
          other.country == this.country &&
          other.timeZone == this.timeZone &&
          other.isGuest == this.isGuest &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProfilesCompanion extends UpdateCompanion<ProfileRow> {
  final Value<String> id;
  final Value<String?> remoteUserId;
  final Value<String?> displayName;
  final Value<int?> age;
  final Value<double?> weightKg;
  final Value<String?> country;
  final Value<String?> timeZone;
  final Value<bool> isGuest;
  final Value<bool> onboardingCompleted;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.remoteUserId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.age = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.country = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.isGuest = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    this.remoteUserId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.age = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.country = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.isGuest = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProfileRow> custom({
    Expression<String>? id,
    Expression<String>? remoteUserId,
    Expression<String>? displayName,
    Expression<int>? age,
    Expression<double>? weightKg,
    Expression<String>? country,
    Expression<String>? timeZone,
    Expression<bool>? isGuest,
    Expression<bool>? onboardingCompleted,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (remoteUserId != null) 'remote_user_id': remoteUserId,
      if (displayName != null) 'display_name': displayName,
      if (age != null) 'age': age,
      if (weightKg != null) 'weight_kg': weightKg,
      if (country != null) 'country': country,
      if (timeZone != null) 'time_zone': timeZone,
      if (isGuest != null) 'is_guest': isGuest,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String?>? remoteUserId,
    Value<String?>? displayName,
    Value<int?>? age,
    Value<double?>? weightKg,
    Value<String?>? country,
    Value<String?>? timeZone,
    Value<bool>? isGuest,
    Value<bool>? onboardingCompleted,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      remoteUserId: remoteUserId ?? this.remoteUserId,
      displayName: displayName ?? this.displayName,
      age: age ?? this.age,
      weightKg: weightKg ?? this.weightKg,
      country: country ?? this.country,
      timeZone: timeZone ?? this.timeZone,
      isGuest: isGuest ?? this.isGuest,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (remoteUserId.present) {
      map['remote_user_id'] = Variable<String>(remoteUserId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (isGuest.present) {
      map['is_guest'] = Variable<bool>(isGuest.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('remoteUserId: $remoteUserId, ')
          ..write('displayName: $displayName, ')
          ..write('age: $age, ')
          ..write('weightKg: $weightKg, ')
          ..write('country: $country, ')
          ..write('timeZone: $timeZone, ')
          ..write('isGuest: $isGuest, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HydrationSettingsTable extends HydrationSettings
    with TableInfo<$HydrationSettingsTable, HydrationSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HydrationSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _dailyTargetMlMeta = const VerificationMeta(
    'dailyTargetMl',
  );
  @override
  late final GeneratedColumn<int> dailyTargetMl = GeneratedColumn<int>(
    'daily_target_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetSourceMeta = const VerificationMeta(
    'targetSource',
  );
  @override
  late final GeneratedColumn<String> targetSource = GeneratedColumn<String>(
    'target_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _doctorNoteMeta = const VerificationMeta(
    'doctorNote',
  );
  @override
  late final GeneratedColumn<String> doctorNote = GeneratedColumn<String>(
    'doctor_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderAmountMlMeta = const VerificationMeta(
    'reminderAmountMl',
  );
  @override
  late final GeneratedColumn<int> reminderAmountMl = GeneratedColumn<int>(
    'reminder_amount_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(250),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    dailyTargetMl,
    targetSource,
    doctorNote,
    reminderAmountMl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hydration_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<HydrationSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('daily_target_ml')) {
      context.handle(
        _dailyTargetMlMeta,
        dailyTargetMl.isAcceptableOrUnknown(
          data['daily_target_ml']!,
          _dailyTargetMlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyTargetMlMeta);
    }
    if (data.containsKey('target_source')) {
      context.handle(
        _targetSourceMeta,
        targetSource.isAcceptableOrUnknown(
          data['target_source']!,
          _targetSourceMeta,
        ),
      );
    }
    if (data.containsKey('doctor_note')) {
      context.handle(
        _doctorNoteMeta,
        doctorNote.isAcceptableOrUnknown(data['doctor_note']!, _doctorNoteMeta),
      );
    }
    if (data.containsKey('reminder_amount_ml')) {
      context.handle(
        _reminderAmountMlMeta,
        reminderAmountMl.isAcceptableOrUnknown(
          data['reminder_amount_ml']!,
          _reminderAmountMlMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId},
  ];
  @override
  HydrationSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HydrationSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      dailyTargetMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_target_ml'],
      )!,
      targetSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_source'],
      )!,
      doctorNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doctor_note'],
      ),
      reminderAmountMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_amount_ml'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HydrationSettingsTable createAlias(String alias) {
    return $HydrationSettingsTable(attachedDatabase, alias);
  }
}

class HydrationSettingsRow extends DataClass
    implements Insertable<HydrationSettingsRow> {
  final String id;
  final String profileId;
  final int dailyTargetMl;

  /// `manual` | `doctor` | `default`. A `doctor` target is never changed by
  /// the app automatically.
  final String targetSource;
  final String? doctorNote;

  /// Amount logged when the user taps DONE directly on a notification.
  final int reminderAmountMl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HydrationSettingsRow({
    required this.id,
    required this.profileId,
    required this.dailyTargetMl,
    required this.targetSource,
    this.doctorNote,
    required this.reminderAmountMl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['daily_target_ml'] = Variable<int>(dailyTargetMl);
    map['target_source'] = Variable<String>(targetSource);
    if (!nullToAbsent || doctorNote != null) {
      map['doctor_note'] = Variable<String>(doctorNote);
    }
    map['reminder_amount_ml'] = Variable<int>(reminderAmountMl);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HydrationSettingsCompanion toCompanion(bool nullToAbsent) {
    return HydrationSettingsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      dailyTargetMl: Value(dailyTargetMl),
      targetSource: Value(targetSource),
      doctorNote: doctorNote == null && nullToAbsent
          ? const Value.absent()
          : Value(doctorNote),
      reminderAmountMl: Value(reminderAmountMl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HydrationSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HydrationSettingsRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      dailyTargetMl: serializer.fromJson<int>(json['dailyTargetMl']),
      targetSource: serializer.fromJson<String>(json['targetSource']),
      doctorNote: serializer.fromJson<String?>(json['doctorNote']),
      reminderAmountMl: serializer.fromJson<int>(json['reminderAmountMl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'dailyTargetMl': serializer.toJson<int>(dailyTargetMl),
      'targetSource': serializer.toJson<String>(targetSource),
      'doctorNote': serializer.toJson<String?>(doctorNote),
      'reminderAmountMl': serializer.toJson<int>(reminderAmountMl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HydrationSettingsRow copyWith({
    String? id,
    String? profileId,
    int? dailyTargetMl,
    String? targetSource,
    Value<String?> doctorNote = const Value.absent(),
    int? reminderAmountMl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HydrationSettingsRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    dailyTargetMl: dailyTargetMl ?? this.dailyTargetMl,
    targetSource: targetSource ?? this.targetSource,
    doctorNote: doctorNote.present ? doctorNote.value : this.doctorNote,
    reminderAmountMl: reminderAmountMl ?? this.reminderAmountMl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HydrationSettingsRow copyWithCompanion(HydrationSettingsCompanion data) {
    return HydrationSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      dailyTargetMl: data.dailyTargetMl.present
          ? data.dailyTargetMl.value
          : this.dailyTargetMl,
      targetSource: data.targetSource.present
          ? data.targetSource.value
          : this.targetSource,
      doctorNote: data.doctorNote.present
          ? data.doctorNote.value
          : this.doctorNote,
      reminderAmountMl: data.reminderAmountMl.present
          ? data.reminderAmountMl.value
          : this.reminderAmountMl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HydrationSettingsRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('dailyTargetMl: $dailyTargetMl, ')
          ..write('targetSource: $targetSource, ')
          ..write('doctorNote: $doctorNote, ')
          ..write('reminderAmountMl: $reminderAmountMl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    dailyTargetMl,
    targetSource,
    doctorNote,
    reminderAmountMl,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HydrationSettingsRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.dailyTargetMl == this.dailyTargetMl &&
          other.targetSource == this.targetSource &&
          other.doctorNote == this.doctorNote &&
          other.reminderAmountMl == this.reminderAmountMl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HydrationSettingsCompanion extends UpdateCompanion<HydrationSettingsRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<int> dailyTargetMl;
  final Value<String> targetSource;
  final Value<String?> doctorNote;
  final Value<int> reminderAmountMl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const HydrationSettingsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.dailyTargetMl = const Value.absent(),
    this.targetSource = const Value.absent(),
    this.doctorNote = const Value.absent(),
    this.reminderAmountMl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HydrationSettingsCompanion.insert({
    required String id,
    required String profileId,
    required int dailyTargetMl,
    this.targetSource = const Value.absent(),
    this.doctorNote = const Value.absent(),
    this.reminderAmountMl = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       dailyTargetMl = Value(dailyTargetMl),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HydrationSettingsRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<int>? dailyTargetMl,
    Expression<String>? targetSource,
    Expression<String>? doctorNote,
    Expression<int>? reminderAmountMl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (dailyTargetMl != null) 'daily_target_ml': dailyTargetMl,
      if (targetSource != null) 'target_source': targetSource,
      if (doctorNote != null) 'doctor_note': doctorNote,
      if (reminderAmountMl != null) 'reminder_amount_ml': reminderAmountMl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HydrationSettingsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<int>? dailyTargetMl,
    Value<String>? targetSource,
    Value<String?>? doctorNote,
    Value<int>? reminderAmountMl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return HydrationSettingsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      dailyTargetMl: dailyTargetMl ?? this.dailyTargetMl,
      targetSource: targetSource ?? this.targetSource,
      doctorNote: doctorNote ?? this.doctorNote,
      reminderAmountMl: reminderAmountMl ?? this.reminderAmountMl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (dailyTargetMl.present) {
      map['daily_target_ml'] = Variable<int>(dailyTargetMl.value);
    }
    if (targetSource.present) {
      map['target_source'] = Variable<String>(targetSource.value);
    }
    if (doctorNote.present) {
      map['doctor_note'] = Variable<String>(doctorNote.value);
    }
    if (reminderAmountMl.present) {
      map['reminder_amount_ml'] = Variable<int>(reminderAmountMl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HydrationSettingsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('dailyTargetMl: $dailyTargetMl, ')
          ..write('targetSource: $targetSource, ')
          ..write('doctorNote: $doctorNote, ')
          ..write('reminderAmountMl: $reminderAmountMl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderSchedulesTable extends ReminderSchedules
    with TableInfo<$ReminderSchedulesTable, ReminderScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _startMinuteMeta = const VerificationMeta(
    'startMinute',
  );
  @override
  late final GeneratedColumn<int> startMinute = GeneratedColumn<int>(
    'start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(480),
  );
  static const VerificationMeta _endMinuteMeta = const VerificationMeta(
    'endMinute',
  );
  @override
  late final GeneratedColumn<int> endMinute = GeneratedColumn<int>(
    'end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1320),
  );
  static const VerificationMeta _intervalMinutesMeta = const VerificationMeta(
    'intervalMinutes',
  );
  @override
  late final GeneratedColumn<int> intervalMinutes = GeneratedColumn<int>(
    'interval_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _repeatUntilDoneMeta = const VerificationMeta(
    'repeatUntilDone',
  );
  @override
  late final GeneratedColumn<bool> repeatUntilDone = GeneratedColumn<bool>(
    'repeat_until_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("repeat_until_done" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _repeatIntervalMinutesMeta =
      const VerificationMeta('repeatIntervalMinutes');
  @override
  late final GeneratedColumn<int> repeatIntervalMinutes = GeneratedColumn<int>(
    'repeat_interval_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _maxRepeatCountMeta = const VerificationMeta(
    'maxRepeatCount',
  );
  @override
  late final GeneratedColumn<int> maxRepeatCount = GeneratedColumn<int>(
    'max_repeat_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _snoozeMinutesMeta = const VerificationMeta(
    'snoozeMinutes',
  );
  @override
  late final GeneratedColumn<int> snoozeMinutes = GeneratedColumn<int>(
    'snooze_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _quietEnabledMeta = const VerificationMeta(
    'quietEnabled',
  );
  @override
  late final GeneratedColumn<bool> quietEnabled = GeneratedColumn<bool>(
    'quiet_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("quiet_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _quietStartMinuteMeta = const VerificationMeta(
    'quietStartMinute',
  );
  @override
  late final GeneratedColumn<int> quietStartMinute = GeneratedColumn<int>(
    'quiet_start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(780),
  );
  static const VerificationMeta _quietEndMinuteMeta = const VerificationMeta(
    'quietEndMinute',
  );
  @override
  late final GeneratedColumn<int> quietEndMinute = GeneratedColumn<int>(
    'quiet_end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(840),
  );
  static const VerificationMeta _weekendModeMeta = const VerificationMeta(
    'weekendMode',
  );
  @override
  late final GeneratedColumn<String> weekendMode = GeneratedColumn<String>(
    'weekend_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('same'),
  );
  static const VerificationMeta _weekendStartMinuteMeta =
      const VerificationMeta('weekendStartMinute');
  @override
  late final GeneratedColumn<int> weekendStartMinute = GeneratedColumn<int>(
    'weekend_start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(540),
  );
  static const VerificationMeta _weekendEndMinuteMeta = const VerificationMeta(
    'weekendEndMinute',
  );
  @override
  late final GeneratedColumn<int> weekendEndMinute = GeneratedColumn<int>(
    'weekend_end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1320),
  );
  static const VerificationMeta _weekendDaysMeta = const VerificationMeta(
    'weekendDays',
  );
  @override
  late final GeneratedColumn<String> weekendDays = GeneratedColumn<String>(
    'weekend_days',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('6,7'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    enabled,
    startMinute,
    endMinute,
    intervalMinutes,
    repeatUntilDone,
    repeatIntervalMinutes,
    maxRepeatCount,
    snoozeMinutes,
    quietEnabled,
    quietStartMinute,
    quietEndMinute,
    weekendMode,
    weekendStartMinute,
    weekendEndMinute,
    weekendDays,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderScheduleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('start_minute')) {
      context.handle(
        _startMinuteMeta,
        startMinute.isAcceptableOrUnknown(
          data['start_minute']!,
          _startMinuteMeta,
        ),
      );
    }
    if (data.containsKey('end_minute')) {
      context.handle(
        _endMinuteMeta,
        endMinute.isAcceptableOrUnknown(data['end_minute']!, _endMinuteMeta),
      );
    }
    if (data.containsKey('interval_minutes')) {
      context.handle(
        _intervalMinutesMeta,
        intervalMinutes.isAcceptableOrUnknown(
          data['interval_minutes']!,
          _intervalMinutesMeta,
        ),
      );
    }
    if (data.containsKey('repeat_until_done')) {
      context.handle(
        _repeatUntilDoneMeta,
        repeatUntilDone.isAcceptableOrUnknown(
          data['repeat_until_done']!,
          _repeatUntilDoneMeta,
        ),
      );
    }
    if (data.containsKey('repeat_interval_minutes')) {
      context.handle(
        _repeatIntervalMinutesMeta,
        repeatIntervalMinutes.isAcceptableOrUnknown(
          data['repeat_interval_minutes']!,
          _repeatIntervalMinutesMeta,
        ),
      );
    }
    if (data.containsKey('max_repeat_count')) {
      context.handle(
        _maxRepeatCountMeta,
        maxRepeatCount.isAcceptableOrUnknown(
          data['max_repeat_count']!,
          _maxRepeatCountMeta,
        ),
      );
    }
    if (data.containsKey('snooze_minutes')) {
      context.handle(
        _snoozeMinutesMeta,
        snoozeMinutes.isAcceptableOrUnknown(
          data['snooze_minutes']!,
          _snoozeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('quiet_enabled')) {
      context.handle(
        _quietEnabledMeta,
        quietEnabled.isAcceptableOrUnknown(
          data['quiet_enabled']!,
          _quietEnabledMeta,
        ),
      );
    }
    if (data.containsKey('quiet_start_minute')) {
      context.handle(
        _quietStartMinuteMeta,
        quietStartMinute.isAcceptableOrUnknown(
          data['quiet_start_minute']!,
          _quietStartMinuteMeta,
        ),
      );
    }
    if (data.containsKey('quiet_end_minute')) {
      context.handle(
        _quietEndMinuteMeta,
        quietEndMinute.isAcceptableOrUnknown(
          data['quiet_end_minute']!,
          _quietEndMinuteMeta,
        ),
      );
    }
    if (data.containsKey('weekend_mode')) {
      context.handle(
        _weekendModeMeta,
        weekendMode.isAcceptableOrUnknown(
          data['weekend_mode']!,
          _weekendModeMeta,
        ),
      );
    }
    if (data.containsKey('weekend_start_minute')) {
      context.handle(
        _weekendStartMinuteMeta,
        weekendStartMinute.isAcceptableOrUnknown(
          data['weekend_start_minute']!,
          _weekendStartMinuteMeta,
        ),
      );
    }
    if (data.containsKey('weekend_end_minute')) {
      context.handle(
        _weekendEndMinuteMeta,
        weekendEndMinute.isAcceptableOrUnknown(
          data['weekend_end_minute']!,
          _weekendEndMinuteMeta,
        ),
      );
    }
    if (data.containsKey('weekend_days')) {
      context.handle(
        _weekendDaysMeta,
        weekendDays.isAcceptableOrUnknown(
          data['weekend_days']!,
          _weekendDaysMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId},
  ];
  @override
  ReminderScheduleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderScheduleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      startMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minute'],
      )!,
      endMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minute'],
      )!,
      intervalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_minutes'],
      )!,
      repeatUntilDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}repeat_until_done'],
      )!,
      repeatIntervalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_interval_minutes'],
      )!,
      maxRepeatCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_repeat_count'],
      )!,
      snoozeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snooze_minutes'],
      )!,
      quietEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}quiet_enabled'],
      )!,
      quietStartMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_start_minute'],
      )!,
      quietEndMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_end_minute'],
      )!,
      weekendMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekend_mode'],
      )!,
      weekendStartMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekend_start_minute'],
      )!,
      weekendEndMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekend_end_minute'],
      )!,
      weekendDays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekend_days'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReminderSchedulesTable createAlias(String alias) {
    return $ReminderSchedulesTable(attachedDatabase, alias);
  }
}

class ReminderScheduleRow extends DataClass
    implements Insertable<ReminderScheduleRow> {
  final String id;
  final String profileId;
  final bool enabled;
  final int startMinute;
  final int endMinute;
  final int intervalMinutes;
  final bool repeatUntilDone;
  final int repeatIntervalMinutes;
  final int maxRepeatCount;
  final int snoozeMinutes;
  final bool quietEnabled;
  final int quietStartMinute;
  final int quietEndMinute;

  /// `same` | `custom` | `off`
  final String weekendMode;
  final int weekendStartMinute;
  final int weekendEndMinute;

  /// Comma separated ISO weekdays (1 = Monday … 7 = Sunday).
  final String weekendDays;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ReminderScheduleRow({
    required this.id,
    required this.profileId,
    required this.enabled,
    required this.startMinute,
    required this.endMinute,
    required this.intervalMinutes,
    required this.repeatUntilDone,
    required this.repeatIntervalMinutes,
    required this.maxRepeatCount,
    required this.snoozeMinutes,
    required this.quietEnabled,
    required this.quietStartMinute,
    required this.quietEndMinute,
    required this.weekendMode,
    required this.weekendStartMinute,
    required this.weekendEndMinute,
    required this.weekendDays,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['enabled'] = Variable<bool>(enabled);
    map['start_minute'] = Variable<int>(startMinute);
    map['end_minute'] = Variable<int>(endMinute);
    map['interval_minutes'] = Variable<int>(intervalMinutes);
    map['repeat_until_done'] = Variable<bool>(repeatUntilDone);
    map['repeat_interval_minutes'] = Variable<int>(repeatIntervalMinutes);
    map['max_repeat_count'] = Variable<int>(maxRepeatCount);
    map['snooze_minutes'] = Variable<int>(snoozeMinutes);
    map['quiet_enabled'] = Variable<bool>(quietEnabled);
    map['quiet_start_minute'] = Variable<int>(quietStartMinute);
    map['quiet_end_minute'] = Variable<int>(quietEndMinute);
    map['weekend_mode'] = Variable<String>(weekendMode);
    map['weekend_start_minute'] = Variable<int>(weekendStartMinute);
    map['weekend_end_minute'] = Variable<int>(weekendEndMinute);
    map['weekend_days'] = Variable<String>(weekendDays);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReminderSchedulesCompanion toCompanion(bool nullToAbsent) {
    return ReminderSchedulesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      enabled: Value(enabled),
      startMinute: Value(startMinute),
      endMinute: Value(endMinute),
      intervalMinutes: Value(intervalMinutes),
      repeatUntilDone: Value(repeatUntilDone),
      repeatIntervalMinutes: Value(repeatIntervalMinutes),
      maxRepeatCount: Value(maxRepeatCount),
      snoozeMinutes: Value(snoozeMinutes),
      quietEnabled: Value(quietEnabled),
      quietStartMinute: Value(quietStartMinute),
      quietEndMinute: Value(quietEndMinute),
      weekendMode: Value(weekendMode),
      weekendStartMinute: Value(weekendStartMinute),
      weekendEndMinute: Value(weekendEndMinute),
      weekendDays: Value(weekendDays),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReminderScheduleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderScheduleRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      startMinute: serializer.fromJson<int>(json['startMinute']),
      endMinute: serializer.fromJson<int>(json['endMinute']),
      intervalMinutes: serializer.fromJson<int>(json['intervalMinutes']),
      repeatUntilDone: serializer.fromJson<bool>(json['repeatUntilDone']),
      repeatIntervalMinutes: serializer.fromJson<int>(
        json['repeatIntervalMinutes'],
      ),
      maxRepeatCount: serializer.fromJson<int>(json['maxRepeatCount']),
      snoozeMinutes: serializer.fromJson<int>(json['snoozeMinutes']),
      quietEnabled: serializer.fromJson<bool>(json['quietEnabled']),
      quietStartMinute: serializer.fromJson<int>(json['quietStartMinute']),
      quietEndMinute: serializer.fromJson<int>(json['quietEndMinute']),
      weekendMode: serializer.fromJson<String>(json['weekendMode']),
      weekendStartMinute: serializer.fromJson<int>(json['weekendStartMinute']),
      weekendEndMinute: serializer.fromJson<int>(json['weekendEndMinute']),
      weekendDays: serializer.fromJson<String>(json['weekendDays']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'enabled': serializer.toJson<bool>(enabled),
      'startMinute': serializer.toJson<int>(startMinute),
      'endMinute': serializer.toJson<int>(endMinute),
      'intervalMinutes': serializer.toJson<int>(intervalMinutes),
      'repeatUntilDone': serializer.toJson<bool>(repeatUntilDone),
      'repeatIntervalMinutes': serializer.toJson<int>(repeatIntervalMinutes),
      'maxRepeatCount': serializer.toJson<int>(maxRepeatCount),
      'snoozeMinutes': serializer.toJson<int>(snoozeMinutes),
      'quietEnabled': serializer.toJson<bool>(quietEnabled),
      'quietStartMinute': serializer.toJson<int>(quietStartMinute),
      'quietEndMinute': serializer.toJson<int>(quietEndMinute),
      'weekendMode': serializer.toJson<String>(weekendMode),
      'weekendStartMinute': serializer.toJson<int>(weekendStartMinute),
      'weekendEndMinute': serializer.toJson<int>(weekendEndMinute),
      'weekendDays': serializer.toJson<String>(weekendDays),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReminderScheduleRow copyWith({
    String? id,
    String? profileId,
    bool? enabled,
    int? startMinute,
    int? endMinute,
    int? intervalMinutes,
    bool? repeatUntilDone,
    int? repeatIntervalMinutes,
    int? maxRepeatCount,
    int? snoozeMinutes,
    bool? quietEnabled,
    int? quietStartMinute,
    int? quietEndMinute,
    String? weekendMode,
    int? weekendStartMinute,
    int? weekendEndMinute,
    String? weekendDays,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ReminderScheduleRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    enabled: enabled ?? this.enabled,
    startMinute: startMinute ?? this.startMinute,
    endMinute: endMinute ?? this.endMinute,
    intervalMinutes: intervalMinutes ?? this.intervalMinutes,
    repeatUntilDone: repeatUntilDone ?? this.repeatUntilDone,
    repeatIntervalMinutes: repeatIntervalMinutes ?? this.repeatIntervalMinutes,
    maxRepeatCount: maxRepeatCount ?? this.maxRepeatCount,
    snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
    quietEnabled: quietEnabled ?? this.quietEnabled,
    quietStartMinute: quietStartMinute ?? this.quietStartMinute,
    quietEndMinute: quietEndMinute ?? this.quietEndMinute,
    weekendMode: weekendMode ?? this.weekendMode,
    weekendStartMinute: weekendStartMinute ?? this.weekendStartMinute,
    weekendEndMinute: weekendEndMinute ?? this.weekendEndMinute,
    weekendDays: weekendDays ?? this.weekendDays,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReminderScheduleRow copyWithCompanion(ReminderSchedulesCompanion data) {
    return ReminderScheduleRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      startMinute: data.startMinute.present
          ? data.startMinute.value
          : this.startMinute,
      endMinute: data.endMinute.present ? data.endMinute.value : this.endMinute,
      intervalMinutes: data.intervalMinutes.present
          ? data.intervalMinutes.value
          : this.intervalMinutes,
      repeatUntilDone: data.repeatUntilDone.present
          ? data.repeatUntilDone.value
          : this.repeatUntilDone,
      repeatIntervalMinutes: data.repeatIntervalMinutes.present
          ? data.repeatIntervalMinutes.value
          : this.repeatIntervalMinutes,
      maxRepeatCount: data.maxRepeatCount.present
          ? data.maxRepeatCount.value
          : this.maxRepeatCount,
      snoozeMinutes: data.snoozeMinutes.present
          ? data.snoozeMinutes.value
          : this.snoozeMinutes,
      quietEnabled: data.quietEnabled.present
          ? data.quietEnabled.value
          : this.quietEnabled,
      quietStartMinute: data.quietStartMinute.present
          ? data.quietStartMinute.value
          : this.quietStartMinute,
      quietEndMinute: data.quietEndMinute.present
          ? data.quietEndMinute.value
          : this.quietEndMinute,
      weekendMode: data.weekendMode.present
          ? data.weekendMode.value
          : this.weekendMode,
      weekendStartMinute: data.weekendStartMinute.present
          ? data.weekendStartMinute.value
          : this.weekendStartMinute,
      weekendEndMinute: data.weekendEndMinute.present
          ? data.weekendEndMinute.value
          : this.weekendEndMinute,
      weekendDays: data.weekendDays.present
          ? data.weekendDays.value
          : this.weekendDays,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderScheduleRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('enabled: $enabled, ')
          ..write('startMinute: $startMinute, ')
          ..write('endMinute: $endMinute, ')
          ..write('intervalMinutes: $intervalMinutes, ')
          ..write('repeatUntilDone: $repeatUntilDone, ')
          ..write('repeatIntervalMinutes: $repeatIntervalMinutes, ')
          ..write('maxRepeatCount: $maxRepeatCount, ')
          ..write('snoozeMinutes: $snoozeMinutes, ')
          ..write('quietEnabled: $quietEnabled, ')
          ..write('quietStartMinute: $quietStartMinute, ')
          ..write('quietEndMinute: $quietEndMinute, ')
          ..write('weekendMode: $weekendMode, ')
          ..write('weekendStartMinute: $weekendStartMinute, ')
          ..write('weekendEndMinute: $weekendEndMinute, ')
          ..write('weekendDays: $weekendDays, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    enabled,
    startMinute,
    endMinute,
    intervalMinutes,
    repeatUntilDone,
    repeatIntervalMinutes,
    maxRepeatCount,
    snoozeMinutes,
    quietEnabled,
    quietStartMinute,
    quietEndMinute,
    weekendMode,
    weekendStartMinute,
    weekendEndMinute,
    weekendDays,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderScheduleRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.enabled == this.enabled &&
          other.startMinute == this.startMinute &&
          other.endMinute == this.endMinute &&
          other.intervalMinutes == this.intervalMinutes &&
          other.repeatUntilDone == this.repeatUntilDone &&
          other.repeatIntervalMinutes == this.repeatIntervalMinutes &&
          other.maxRepeatCount == this.maxRepeatCount &&
          other.snoozeMinutes == this.snoozeMinutes &&
          other.quietEnabled == this.quietEnabled &&
          other.quietStartMinute == this.quietStartMinute &&
          other.quietEndMinute == this.quietEndMinute &&
          other.weekendMode == this.weekendMode &&
          other.weekendStartMinute == this.weekendStartMinute &&
          other.weekendEndMinute == this.weekendEndMinute &&
          other.weekendDays == this.weekendDays &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReminderSchedulesCompanion extends UpdateCompanion<ReminderScheduleRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<bool> enabled;
  final Value<int> startMinute;
  final Value<int> endMinute;
  final Value<int> intervalMinutes;
  final Value<bool> repeatUntilDone;
  final Value<int> repeatIntervalMinutes;
  final Value<int> maxRepeatCount;
  final Value<int> snoozeMinutes;
  final Value<bool> quietEnabled;
  final Value<int> quietStartMinute;
  final Value<int> quietEndMinute;
  final Value<String> weekendMode;
  final Value<int> weekendStartMinute;
  final Value<int> weekendEndMinute;
  final Value<String> weekendDays;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ReminderSchedulesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.startMinute = const Value.absent(),
    this.endMinute = const Value.absent(),
    this.intervalMinutes = const Value.absent(),
    this.repeatUntilDone = const Value.absent(),
    this.repeatIntervalMinutes = const Value.absent(),
    this.maxRepeatCount = const Value.absent(),
    this.snoozeMinutes = const Value.absent(),
    this.quietEnabled = const Value.absent(),
    this.quietStartMinute = const Value.absent(),
    this.quietEndMinute = const Value.absent(),
    this.weekendMode = const Value.absent(),
    this.weekendStartMinute = const Value.absent(),
    this.weekendEndMinute = const Value.absent(),
    this.weekendDays = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderSchedulesCompanion.insert({
    required String id,
    required String profileId,
    this.enabled = const Value.absent(),
    this.startMinute = const Value.absent(),
    this.endMinute = const Value.absent(),
    this.intervalMinutes = const Value.absent(),
    this.repeatUntilDone = const Value.absent(),
    this.repeatIntervalMinutes = const Value.absent(),
    this.maxRepeatCount = const Value.absent(),
    this.snoozeMinutes = const Value.absent(),
    this.quietEnabled = const Value.absent(),
    this.quietStartMinute = const Value.absent(),
    this.quietEndMinute = const Value.absent(),
    this.weekendMode = const Value.absent(),
    this.weekendStartMinute = const Value.absent(),
    this.weekendEndMinute = const Value.absent(),
    this.weekendDays = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ReminderScheduleRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<bool>? enabled,
    Expression<int>? startMinute,
    Expression<int>? endMinute,
    Expression<int>? intervalMinutes,
    Expression<bool>? repeatUntilDone,
    Expression<int>? repeatIntervalMinutes,
    Expression<int>? maxRepeatCount,
    Expression<int>? snoozeMinutes,
    Expression<bool>? quietEnabled,
    Expression<int>? quietStartMinute,
    Expression<int>? quietEndMinute,
    Expression<String>? weekendMode,
    Expression<int>? weekendStartMinute,
    Expression<int>? weekendEndMinute,
    Expression<String>? weekendDays,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (enabled != null) 'enabled': enabled,
      if (startMinute != null) 'start_minute': startMinute,
      if (endMinute != null) 'end_minute': endMinute,
      if (intervalMinutes != null) 'interval_minutes': intervalMinutes,
      if (repeatUntilDone != null) 'repeat_until_done': repeatUntilDone,
      if (repeatIntervalMinutes != null)
        'repeat_interval_minutes': repeatIntervalMinutes,
      if (maxRepeatCount != null) 'max_repeat_count': maxRepeatCount,
      if (snoozeMinutes != null) 'snooze_minutes': snoozeMinutes,
      if (quietEnabled != null) 'quiet_enabled': quietEnabled,
      if (quietStartMinute != null) 'quiet_start_minute': quietStartMinute,
      if (quietEndMinute != null) 'quiet_end_minute': quietEndMinute,
      if (weekendMode != null) 'weekend_mode': weekendMode,
      if (weekendStartMinute != null)
        'weekend_start_minute': weekendStartMinute,
      if (weekendEndMinute != null) 'weekend_end_minute': weekendEndMinute,
      if (weekendDays != null) 'weekend_days': weekendDays,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderSchedulesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<bool>? enabled,
    Value<int>? startMinute,
    Value<int>? endMinute,
    Value<int>? intervalMinutes,
    Value<bool>? repeatUntilDone,
    Value<int>? repeatIntervalMinutes,
    Value<int>? maxRepeatCount,
    Value<int>? snoozeMinutes,
    Value<bool>? quietEnabled,
    Value<int>? quietStartMinute,
    Value<int>? quietEndMinute,
    Value<String>? weekendMode,
    Value<int>? weekendStartMinute,
    Value<int>? weekendEndMinute,
    Value<String>? weekendDays,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReminderSchedulesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      enabled: enabled ?? this.enabled,
      startMinute: startMinute ?? this.startMinute,
      endMinute: endMinute ?? this.endMinute,
      intervalMinutes: intervalMinutes ?? this.intervalMinutes,
      repeatUntilDone: repeatUntilDone ?? this.repeatUntilDone,
      repeatIntervalMinutes:
          repeatIntervalMinutes ?? this.repeatIntervalMinutes,
      maxRepeatCount: maxRepeatCount ?? this.maxRepeatCount,
      snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
      quietEnabled: quietEnabled ?? this.quietEnabled,
      quietStartMinute: quietStartMinute ?? this.quietStartMinute,
      quietEndMinute: quietEndMinute ?? this.quietEndMinute,
      weekendMode: weekendMode ?? this.weekendMode,
      weekendStartMinute: weekendStartMinute ?? this.weekendStartMinute,
      weekendEndMinute: weekendEndMinute ?? this.weekendEndMinute,
      weekendDays: weekendDays ?? this.weekendDays,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (startMinute.present) {
      map['start_minute'] = Variable<int>(startMinute.value);
    }
    if (endMinute.present) {
      map['end_minute'] = Variable<int>(endMinute.value);
    }
    if (intervalMinutes.present) {
      map['interval_minutes'] = Variable<int>(intervalMinutes.value);
    }
    if (repeatUntilDone.present) {
      map['repeat_until_done'] = Variable<bool>(repeatUntilDone.value);
    }
    if (repeatIntervalMinutes.present) {
      map['repeat_interval_minutes'] = Variable<int>(
        repeatIntervalMinutes.value,
      );
    }
    if (maxRepeatCount.present) {
      map['max_repeat_count'] = Variable<int>(maxRepeatCount.value);
    }
    if (snoozeMinutes.present) {
      map['snooze_minutes'] = Variable<int>(snoozeMinutes.value);
    }
    if (quietEnabled.present) {
      map['quiet_enabled'] = Variable<bool>(quietEnabled.value);
    }
    if (quietStartMinute.present) {
      map['quiet_start_minute'] = Variable<int>(quietStartMinute.value);
    }
    if (quietEndMinute.present) {
      map['quiet_end_minute'] = Variable<int>(quietEndMinute.value);
    }
    if (weekendMode.present) {
      map['weekend_mode'] = Variable<String>(weekendMode.value);
    }
    if (weekendStartMinute.present) {
      map['weekend_start_minute'] = Variable<int>(weekendStartMinute.value);
    }
    if (weekendEndMinute.present) {
      map['weekend_end_minute'] = Variable<int>(weekendEndMinute.value);
    }
    if (weekendDays.present) {
      map['weekend_days'] = Variable<String>(weekendDays.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('enabled: $enabled, ')
          ..write('startMinute: $startMinute, ')
          ..write('endMinute: $endMinute, ')
          ..write('intervalMinutes: $intervalMinutes, ')
          ..write('repeatUntilDone: $repeatUntilDone, ')
          ..write('repeatIntervalMinutes: $repeatIntervalMinutes, ')
          ..write('maxRepeatCount: $maxRepeatCount, ')
          ..write('snoozeMinutes: $snoozeMinutes, ')
          ..write('quietEnabled: $quietEnabled, ')
          ..write('quietStartMinute: $quietStartMinute, ')
          ..write('quietEndMinute: $quietEndMinute, ')
          ..write('weekendMode: $weekendMode, ')
          ..write('weekendStartMinute: $weekendStartMinute, ')
          ..write('weekendEndMinute: $weekendEndMinute, ')
          ..write('weekendDays: $weekendDays, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContainersTable extends Containers
    with TableInfo<$ContainersTable, ContainerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContainersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('glass'),
  );
  static const VerificationMeta _volumeMlMeta = const VerificationMeta(
    'volumeMl',
  );
  @override
  late final GeneratedColumn<int> volumeMl = GeneratedColumn<int>(
    'volume_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    name,
    kind,
    volumeMl,
    sortOrder,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'containers';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContainerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('volume_ml')) {
      context.handle(
        _volumeMlMeta,
        volumeMl.isAcceptableOrUnknown(data['volume_ml']!, _volumeMlMeta),
      );
    } else if (isInserting) {
      context.missing(_volumeMlMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContainerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContainerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      volumeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}volume_ml'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ContainersTable createAlias(String alias) {
    return $ContainersTable(attachedDatabase, alias);
  }
}

class ContainerRow extends DataClass implements Insertable<ContainerRow> {
  final String id;
  final String profileId;
  final String name;

  /// `glass` | `bottle` | `cup`
  final String kind;
  final int volumeMl;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ContainerRow({
    required this.id,
    required this.profileId,
    required this.name,
    required this.kind,
    required this.volumeMl,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['volume_ml'] = Variable<int>(volumeMl);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ContainersCompanion toCompanion(bool nullToAbsent) {
    return ContainersCompanion(
      id: Value(id),
      profileId: Value(profileId),
      name: Value(name),
      kind: Value(kind),
      volumeMl: Value(volumeMl),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ContainerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContainerRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      volumeMl: serializer.fromJson<int>(json['volumeMl']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'volumeMl': serializer.toJson<int>(volumeMl),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ContainerRow copyWith({
    String? id,
    String? profileId,
    String? name,
    String? kind,
    int? volumeMl,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ContainerRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    volumeMl: volumeMl ?? this.volumeMl,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ContainerRow copyWithCompanion(ContainersCompanion data) {
    return ContainerRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      volumeMl: data.volumeMl.present ? data.volumeMl.value : this.volumeMl,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContainerRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    name,
    kind,
    volumeMl,
    sortOrder,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContainerRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.volumeMl == this.volumeMl &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ContainersCompanion extends UpdateCompanion<ContainerRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> name;
  final Value<String> kind;
  final Value<int> volumeMl;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ContainersCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.volumeMl = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContainersCompanion.insert({
    required String id,
    required String profileId,
    required String name,
    this.kind = const Value.absent(),
    required int volumeMl,
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       name = Value(name),
       volumeMl = Value(volumeMl),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ContainerRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<int>? volumeMl,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (volumeMl != null) 'volume_ml': volumeMl,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContainersCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? name,
    Value<String>? kind,
    Value<int>? volumeMl,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ContainersCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      volumeMl: volumeMl ?? this.volumeMl,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (volumeMl.present) {
      map['volume_ml'] = Variable<int>(volumeMl.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContainersCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WaterLogsTable extends WaterLogs
    with TableInfo<$WaterLogsTable, WaterLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _amountMlMeta = const VerificationMeta(
    'amountMl',
  );
  @override
  late final GeneratedColumn<int> amountMl = GeneratedColumn<int>(
    'amount_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('quick'),
  );
  static const VerificationMeta _containerIdMeta = const VerificationMeta(
    'containerId',
  );
  @override
  late final GeneratedColumn<String> containerId = GeneratedColumn<String>(
    'container_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderEventIdMeta = const VerificationMeta(
    'reminderEventId',
  );
  @override
  late final GeneratedColumn<String> reminderEventId = GeneratedColumn<String>(
    'reminder_event_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    amountMl,
    loggedAt,
    localDate,
    source,
    containerId,
    reminderEventId,
    note,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('amount_ml')) {
      context.handle(
        _amountMlMeta,
        amountMl.isAcceptableOrUnknown(data['amount_ml']!, _amountMlMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMlMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('container_id')) {
      context.handle(
        _containerIdMeta,
        containerId.isAcceptableOrUnknown(
          data['container_id']!,
          _containerIdMeta,
        ),
      );
    }
    if (data.containsKey('reminder_event_id')) {
      context.handle(
        _reminderEventIdMeta,
        reminderEventId.isAcceptableOrUnknown(
          data['reminder_event_id']!,
          _reminderEventIdMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaterLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      amountMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_ml'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      containerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}container_id'],
      ),
      reminderEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_event_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $WaterLogsTable createAlias(String alias) {
    return $WaterLogsTable(attachedDatabase, alias);
  }
}

class WaterLogRow extends DataClass implements Insertable<WaterLogRow> {
  final String id;
  final String profileId;
  final int amountMl;

  /// Instant of drinking (UTC).
  final DateTime loggedAt;

  /// Local calendar day (yyyy-MM-dd) the entry counts towards.
  final String localDate;

  /// `quick` | `custom` | `container` | `reminder` | `historical`
  final String source;
  final String? containerId;

  /// Set when logged through a reminder's DONE action. Unique: one reminder
  /// can never produce two water entries.
  final String? reminderEventId;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const WaterLogRow({
    required this.id,
    required this.profileId,
    required this.amountMl,
    required this.loggedAt,
    required this.localDate,
    required this.source,
    this.containerId,
    this.reminderEventId,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['amount_ml'] = Variable<int>(amountMl);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    map['local_date'] = Variable<String>(localDate);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || containerId != null) {
      map['container_id'] = Variable<String>(containerId);
    }
    if (!nullToAbsent || reminderEventId != null) {
      map['reminder_event_id'] = Variable<String>(reminderEventId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  WaterLogsCompanion toCompanion(bool nullToAbsent) {
    return WaterLogsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      amountMl: Value(amountMl),
      loggedAt: Value(loggedAt),
      localDate: Value(localDate),
      source: Value(source),
      containerId: containerId == null && nullToAbsent
          ? const Value.absent()
          : Value(containerId),
      reminderEventId: reminderEventId == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderEventId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory WaterLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterLogRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      amountMl: serializer.fromJson<int>(json['amountMl']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      localDate: serializer.fromJson<String>(json['localDate']),
      source: serializer.fromJson<String>(json['source']),
      containerId: serializer.fromJson<String?>(json['containerId']),
      reminderEventId: serializer.fromJson<String?>(json['reminderEventId']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'amountMl': serializer.toJson<int>(amountMl),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'localDate': serializer.toJson<String>(localDate),
      'source': serializer.toJson<String>(source),
      'containerId': serializer.toJson<String?>(containerId),
      'reminderEventId': serializer.toJson<String?>(reminderEventId),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  WaterLogRow copyWith({
    String? id,
    String? profileId,
    int? amountMl,
    DateTime? loggedAt,
    String? localDate,
    String? source,
    Value<String?> containerId = const Value.absent(),
    Value<String?> reminderEventId = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => WaterLogRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    amountMl: amountMl ?? this.amountMl,
    loggedAt: loggedAt ?? this.loggedAt,
    localDate: localDate ?? this.localDate,
    source: source ?? this.source,
    containerId: containerId.present ? containerId.value : this.containerId,
    reminderEventId: reminderEventId.present
        ? reminderEventId.value
        : this.reminderEventId,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  WaterLogRow copyWithCompanion(WaterLogsCompanion data) {
    return WaterLogRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      amountMl: data.amountMl.present ? data.amountMl.value : this.amountMl,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      source: data.source.present ? data.source.value : this.source,
      containerId: data.containerId.present
          ? data.containerId.value
          : this.containerId,
      reminderEventId: data.reminderEventId.present
          ? data.reminderEventId.value
          : this.reminderEventId,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('amountMl: $amountMl, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('localDate: $localDate, ')
          ..write('source: $source, ')
          ..write('containerId: $containerId, ')
          ..write('reminderEventId: $reminderEventId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    amountMl,
    loggedAt,
    localDate,
    source,
    containerId,
    reminderEventId,
    note,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterLogRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.amountMl == this.amountMl &&
          other.loggedAt == this.loggedAt &&
          other.localDate == this.localDate &&
          other.source == this.source &&
          other.containerId == this.containerId &&
          other.reminderEventId == this.reminderEventId &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class WaterLogsCompanion extends UpdateCompanion<WaterLogRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<int> amountMl;
  final Value<DateTime> loggedAt;
  final Value<String> localDate;
  final Value<String> source;
  final Value<String?> containerId;
  final Value<String?> reminderEventId;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const WaterLogsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.amountMl = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.source = const Value.absent(),
    this.containerId = const Value.absent(),
    this.reminderEventId = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterLogsCompanion.insert({
    required String id,
    required String profileId,
    required int amountMl,
    required DateTime loggedAt,
    required String localDate,
    this.source = const Value.absent(),
    this.containerId = const Value.absent(),
    this.reminderEventId = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       amountMl = Value(amountMl),
       loggedAt = Value(loggedAt),
       localDate = Value(localDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WaterLogRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<int>? amountMl,
    Expression<DateTime>? loggedAt,
    Expression<String>? localDate,
    Expression<String>? source,
    Expression<String>? containerId,
    Expression<String>? reminderEventId,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (amountMl != null) 'amount_ml': amountMl,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (localDate != null) 'local_date': localDate,
      if (source != null) 'source': source,
      if (containerId != null) 'container_id': containerId,
      if (reminderEventId != null) 'reminder_event_id': reminderEventId,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<int>? amountMl,
    Value<DateTime>? loggedAt,
    Value<String>? localDate,
    Value<String>? source,
    Value<String?>? containerId,
    Value<String?>? reminderEventId,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WaterLogsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      amountMl: amountMl ?? this.amountMl,
      loggedAt: loggedAt ?? this.loggedAt,
      localDate: localDate ?? this.localDate,
      source: source ?? this.source,
      containerId: containerId ?? this.containerId,
      reminderEventId: reminderEventId ?? this.reminderEventId,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (amountMl.present) {
      map['amount_ml'] = Variable<int>(amountMl.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (containerId.present) {
      map['container_id'] = Variable<String>(containerId.value);
    }
    if (reminderEventId.present) {
      map['reminder_event_id'] = Variable<String>(reminderEventId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('amountMl: $amountMl, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('localDate: $localDate, ')
          ..write('source: $source, ')
          ..write('containerId: $containerId, ')
          ..write('reminderEventId: $reminderEventId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderEventsTable extends ReminderEvents
    with TableInfo<$ReminderEventsTable, ReminderEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slotMinuteMeta = const VerificationMeta(
    'slotMinute',
  );
  @override
  late final GeneratedColumn<int> slotMinute = GeneratedColumn<int>(
    'slot_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledAtMeta = const VerificationMeta(
    'scheduledAt',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledAt = GeneratedColumn<DateTime>(
    'scheduled_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _actedAtMeta = const VerificationMeta(
    'actedAt',
  );
  @override
  late final GeneratedColumn<DateTime> actedAt = GeneratedColumn<DateTime>(
    'acted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snoozeCountMeta = const VerificationMeta(
    'snoozeCount',
  );
  @override
  late final GeneratedColumn<int> snoozeCount = GeneratedColumn<int>(
    'snooze_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _snoozedUntilMeta = const VerificationMeta(
    'snoozedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> snoozedUntil = GeneratedColumn<DateTime>(
    'snoozed_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterLogIdMeta = const VerificationMeta(
    'waterLogId',
  );
  @override
  late final GeneratedColumn<String> waterLogId = GeneratedColumn<String>(
    'water_log_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMlMeta = const VerificationMeta(
    'amountMl',
  );
  @override
  late final GeneratedColumn<int> amountMl = GeneratedColumn<int>(
    'amount_ml',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDate,
    slotMinute,
    scheduledAt,
    status,
    actedAt,
    snoozeCount,
    snoozedUntil,
    waterLogId,
    amountMl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('slot_minute')) {
      context.handle(
        _slotMinuteMeta,
        slotMinute.isAcceptableOrUnknown(data['slot_minute']!, _slotMinuteMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMinuteMeta);
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
        _scheduledAtMeta,
        scheduledAt.isAcceptableOrUnknown(
          data['scheduled_at']!,
          _scheduledAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('acted_at')) {
      context.handle(
        _actedAtMeta,
        actedAt.isAcceptableOrUnknown(data['acted_at']!, _actedAtMeta),
      );
    }
    if (data.containsKey('snooze_count')) {
      context.handle(
        _snoozeCountMeta,
        snoozeCount.isAcceptableOrUnknown(
          data['snooze_count']!,
          _snoozeCountMeta,
        ),
      );
    }
    if (data.containsKey('snoozed_until')) {
      context.handle(
        _snoozedUntilMeta,
        snoozedUntil.isAcceptableOrUnknown(
          data['snoozed_until']!,
          _snoozedUntilMeta,
        ),
      );
    }
    if (data.containsKey('water_log_id')) {
      context.handle(
        _waterLogIdMeta,
        waterLogId.isAcceptableOrUnknown(
          data['water_log_id']!,
          _waterLogIdMeta,
        ),
      );
    }
    if (data.containsKey('amount_ml')) {
      context.handle(
        _amountMlMeta,
        amountMl.isAcceptableOrUnknown(data['amount_ml']!, _amountMlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, localDate, slotMinute},
  ];
  @override
  ReminderEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderEventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      slotMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot_minute'],
      )!,
      scheduledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      actedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}acted_at'],
      ),
      snoozeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snooze_count'],
      )!,
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
      waterLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}water_log_id'],
      ),
      amountMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_ml'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReminderEventsTable createAlias(String alias) {
    return $ReminderEventsTable(attachedDatabase, alias);
  }
}

class ReminderEventRow extends DataClass
    implements Insertable<ReminderEventRow> {
  /// Deterministic UUIDv5 of (profileId, localDate, slotMinute) — the same
  /// slot always maps to the same row, in every isolate and on every device.
  final String id;
  final String profileId;
  final String localDate;
  final int slotMinute;
  final DateTime scheduledAt;

  /// `pending` | `snoozed` | `done` | `skipped` | `missed` | `goal_reached`
  final String status;
  final DateTime? actedAt;
  final int snoozeCount;
  final DateTime? snoozedUntil;
  final String? waterLogId;
  final int? amountMl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ReminderEventRow({
    required this.id,
    required this.profileId,
    required this.localDate,
    required this.slotMinute,
    required this.scheduledAt,
    required this.status,
    this.actedAt,
    required this.snoozeCount,
    this.snoozedUntil,
    this.waterLogId,
    this.amountMl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date'] = Variable<String>(localDate);
    map['slot_minute'] = Variable<int>(slotMinute);
    map['scheduled_at'] = Variable<DateTime>(scheduledAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || actedAt != null) {
      map['acted_at'] = Variable<DateTime>(actedAt);
    }
    map['snooze_count'] = Variable<int>(snoozeCount);
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    if (!nullToAbsent || waterLogId != null) {
      map['water_log_id'] = Variable<String>(waterLogId);
    }
    if (!nullToAbsent || amountMl != null) {
      map['amount_ml'] = Variable<int>(amountMl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReminderEventsCompanion toCompanion(bool nullToAbsent) {
    return ReminderEventsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDate: Value(localDate),
      slotMinute: Value(slotMinute),
      scheduledAt: Value(scheduledAt),
      status: Value(status),
      actedAt: actedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(actedAt),
      snoozeCount: Value(snoozeCount),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
      waterLogId: waterLogId == null && nullToAbsent
          ? const Value.absent()
          : Value(waterLogId),
      amountMl: amountMl == null && nullToAbsent
          ? const Value.absent()
          : Value(amountMl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReminderEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderEventRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDate: serializer.fromJson<String>(json['localDate']),
      slotMinute: serializer.fromJson<int>(json['slotMinute']),
      scheduledAt: serializer.fromJson<DateTime>(json['scheduledAt']),
      status: serializer.fromJson<String>(json['status']),
      actedAt: serializer.fromJson<DateTime?>(json['actedAt']),
      snoozeCount: serializer.fromJson<int>(json['snoozeCount']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
      waterLogId: serializer.fromJson<String?>(json['waterLogId']),
      amountMl: serializer.fromJson<int?>(json['amountMl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDate': serializer.toJson<String>(localDate),
      'slotMinute': serializer.toJson<int>(slotMinute),
      'scheduledAt': serializer.toJson<DateTime>(scheduledAt),
      'status': serializer.toJson<String>(status),
      'actedAt': serializer.toJson<DateTime?>(actedAt),
      'snoozeCount': serializer.toJson<int>(snoozeCount),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
      'waterLogId': serializer.toJson<String?>(waterLogId),
      'amountMl': serializer.toJson<int?>(amountMl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReminderEventRow copyWith({
    String? id,
    String? profileId,
    String? localDate,
    int? slotMinute,
    DateTime? scheduledAt,
    String? status,
    Value<DateTime?> actedAt = const Value.absent(),
    int? snoozeCount,
    Value<DateTime?> snoozedUntil = const Value.absent(),
    Value<String?> waterLogId = const Value.absent(),
    Value<int?> amountMl = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ReminderEventRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDate: localDate ?? this.localDate,
    slotMinute: slotMinute ?? this.slotMinute,
    scheduledAt: scheduledAt ?? this.scheduledAt,
    status: status ?? this.status,
    actedAt: actedAt.present ? actedAt.value : this.actedAt,
    snoozeCount: snoozeCount ?? this.snoozeCount,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
    waterLogId: waterLogId.present ? waterLogId.value : this.waterLogId,
    amountMl: amountMl.present ? amountMl.value : this.amountMl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReminderEventRow copyWithCompanion(ReminderEventsCompanion data) {
    return ReminderEventRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      slotMinute: data.slotMinute.present
          ? data.slotMinute.value
          : this.slotMinute,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      status: data.status.present ? data.status.value : this.status,
      actedAt: data.actedAt.present ? data.actedAt.value : this.actedAt,
      snoozeCount: data.snoozeCount.present
          ? data.snoozeCount.value
          : this.snoozeCount,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
      waterLogId: data.waterLogId.present
          ? data.waterLogId.value
          : this.waterLogId,
      amountMl: data.amountMl.present ? data.amountMl.value : this.amountMl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEventRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDate: $localDate, ')
          ..write('slotMinute: $slotMinute, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('status: $status, ')
          ..write('actedAt: $actedAt, ')
          ..write('snoozeCount: $snoozeCount, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('waterLogId: $waterLogId, ')
          ..write('amountMl: $amountMl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDate,
    slotMinute,
    scheduledAt,
    status,
    actedAt,
    snoozeCount,
    snoozedUntil,
    waterLogId,
    amountMl,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderEventRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDate == this.localDate &&
          other.slotMinute == this.slotMinute &&
          other.scheduledAt == this.scheduledAt &&
          other.status == this.status &&
          other.actedAt == this.actedAt &&
          other.snoozeCount == this.snoozeCount &&
          other.snoozedUntil == this.snoozedUntil &&
          other.waterLogId == this.waterLogId &&
          other.amountMl == this.amountMl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReminderEventsCompanion extends UpdateCompanion<ReminderEventRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDate;
  final Value<int> slotMinute;
  final Value<DateTime> scheduledAt;
  final Value<String> status;
  final Value<DateTime?> actedAt;
  final Value<int> snoozeCount;
  final Value<DateTime?> snoozedUntil;
  final Value<String?> waterLogId;
  final Value<int?> amountMl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ReminderEventsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDate = const Value.absent(),
    this.slotMinute = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.status = const Value.absent(),
    this.actedAt = const Value.absent(),
    this.snoozeCount = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.waterLogId = const Value.absent(),
    this.amountMl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderEventsCompanion.insert({
    required String id,
    required String profileId,
    required String localDate,
    required int slotMinute,
    required DateTime scheduledAt,
    this.status = const Value.absent(),
    this.actedAt = const Value.absent(),
    this.snoozeCount = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.waterLogId = const Value.absent(),
    this.amountMl = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDate = Value(localDate),
       slotMinute = Value(slotMinute),
       scheduledAt = Value(scheduledAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ReminderEventRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDate,
    Expression<int>? slotMinute,
    Expression<DateTime>? scheduledAt,
    Expression<String>? status,
    Expression<DateTime>? actedAt,
    Expression<int>? snoozeCount,
    Expression<DateTime>? snoozedUntil,
    Expression<String>? waterLogId,
    Expression<int>? amountMl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDate != null) 'local_date': localDate,
      if (slotMinute != null) 'slot_minute': slotMinute,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (status != null) 'status': status,
      if (actedAt != null) 'acted_at': actedAt,
      if (snoozeCount != null) 'snooze_count': snoozeCount,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (waterLogId != null) 'water_log_id': waterLogId,
      if (amountMl != null) 'amount_ml': amountMl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDate,
    Value<int>? slotMinute,
    Value<DateTime>? scheduledAt,
    Value<String>? status,
    Value<DateTime?>? actedAt,
    Value<int>? snoozeCount,
    Value<DateTime?>? snoozedUntil,
    Value<String?>? waterLogId,
    Value<int?>? amountMl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReminderEventsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDate: localDate ?? this.localDate,
      slotMinute: slotMinute ?? this.slotMinute,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      status: status ?? this.status,
      actedAt: actedAt ?? this.actedAt,
      snoozeCount: snoozeCount ?? this.snoozeCount,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      waterLogId: waterLogId ?? this.waterLogId,
      amountMl: amountMl ?? this.amountMl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (slotMinute.present) {
      map['slot_minute'] = Variable<int>(slotMinute.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (actedAt.present) {
      map['acted_at'] = Variable<DateTime>(actedAt.value);
    }
    if (snoozeCount.present) {
      map['snooze_count'] = Variable<int>(snoozeCount.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    if (waterLogId.present) {
      map['water_log_id'] = Variable<String>(waterLogId.value);
    }
    if (amountMl.present) {
      map['amount_ml'] = Variable<int>(amountMl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderEventsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDate: $localDate, ')
          ..write('slotMinute: $slotMinute, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('status: $status, ')
          ..write('actedAt: $actedAt, ')
          ..write('snoozeCount: $snoozeCount, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('waterLogId: $waterLogId, ')
          ..write('amountMl: $amountMl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailySummariesTable extends DailySummaries
    with TableInfo<$DailySummariesTable, DailySummaryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailySummariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMlMeta = const VerificationMeta(
    'totalMl',
  );
  @override
  late final GeneratedColumn<int> totalMl = GeneratedColumn<int>(
    'total_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetMlMeta = const VerificationMeta(
    'targetMl',
  );
  @override
  late final GeneratedColumn<int> targetMl = GeneratedColumn<int>(
    'target_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryCountMeta = const VerificationMeta(
    'entryCount',
  );
  @override
  late final GeneratedColumn<int> entryCount = GeneratedColumn<int>(
    'entry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _remindersDoneMeta = const VerificationMeta(
    'remindersDone',
  );
  @override
  late final GeneratedColumn<int> remindersDone = GeneratedColumn<int>(
    'reminders_done',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _remindersSkippedMeta = const VerificationMeta(
    'remindersSkipped',
  );
  @override
  late final GeneratedColumn<int> remindersSkipped = GeneratedColumn<int>(
    'reminders_skipped',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _remindersMissedMeta = const VerificationMeta(
    'remindersMissed',
  );
  @override
  late final GeneratedColumn<int> remindersMissed = GeneratedColumn<int>(
    'reminders_missed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _goalMetMeta = const VerificationMeta(
    'goalMet',
  );
  @override
  late final GeneratedColumn<bool> goalMet = GeneratedColumn<bool>(
    'goal_met',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("goal_met" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDate,
    totalMl,
    targetMl,
    entryCount,
    remindersDone,
    remindersSkipped,
    remindersMissed,
    goalMet,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_summaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailySummaryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('total_ml')) {
      context.handle(
        _totalMlMeta,
        totalMl.isAcceptableOrUnknown(data['total_ml']!, _totalMlMeta),
      );
    }
    if (data.containsKey('target_ml')) {
      context.handle(
        _targetMlMeta,
        targetMl.isAcceptableOrUnknown(data['target_ml']!, _targetMlMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMlMeta);
    }
    if (data.containsKey('entry_count')) {
      context.handle(
        _entryCountMeta,
        entryCount.isAcceptableOrUnknown(data['entry_count']!, _entryCountMeta),
      );
    }
    if (data.containsKey('reminders_done')) {
      context.handle(
        _remindersDoneMeta,
        remindersDone.isAcceptableOrUnknown(
          data['reminders_done']!,
          _remindersDoneMeta,
        ),
      );
    }
    if (data.containsKey('reminders_skipped')) {
      context.handle(
        _remindersSkippedMeta,
        remindersSkipped.isAcceptableOrUnknown(
          data['reminders_skipped']!,
          _remindersSkippedMeta,
        ),
      );
    }
    if (data.containsKey('reminders_missed')) {
      context.handle(
        _remindersMissedMeta,
        remindersMissed.isAcceptableOrUnknown(
          data['reminders_missed']!,
          _remindersMissedMeta,
        ),
      );
    }
    if (data.containsKey('goal_met')) {
      context.handle(
        _goalMetMeta,
        goalMet.isAcceptableOrUnknown(data['goal_met']!, _goalMetMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, localDate},
  ];
  @override
  DailySummaryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailySummaryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      totalMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_ml'],
      )!,
      targetMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_ml'],
      )!,
      entryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry_count'],
      )!,
      remindersDone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminders_done'],
      )!,
      remindersSkipped: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminders_skipped'],
      )!,
      remindersMissed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminders_missed'],
      )!,
      goalMet: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}goal_met'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DailySummariesTable createAlias(String alias) {
    return $DailySummariesTable(attachedDatabase, alias);
  }
}

class DailySummaryRow extends DataClass implements Insertable<DailySummaryRow> {
  final String id;
  final String profileId;
  final String localDate;
  final int totalMl;

  /// Target in force on that day — changing today's target never rewrites
  /// history.
  final int targetMl;
  final int entryCount;
  final int remindersDone;
  final int remindersSkipped;
  final int remindersMissed;
  final bool goalMet;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DailySummaryRow({
    required this.id,
    required this.profileId,
    required this.localDate,
    required this.totalMl,
    required this.targetMl,
    required this.entryCount,
    required this.remindersDone,
    required this.remindersSkipped,
    required this.remindersMissed,
    required this.goalMet,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date'] = Variable<String>(localDate);
    map['total_ml'] = Variable<int>(totalMl);
    map['target_ml'] = Variable<int>(targetMl);
    map['entry_count'] = Variable<int>(entryCount);
    map['reminders_done'] = Variable<int>(remindersDone);
    map['reminders_skipped'] = Variable<int>(remindersSkipped);
    map['reminders_missed'] = Variable<int>(remindersMissed);
    map['goal_met'] = Variable<bool>(goalMet);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DailySummariesCompanion toCompanion(bool nullToAbsent) {
    return DailySummariesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDate: Value(localDate),
      totalMl: Value(totalMl),
      targetMl: Value(targetMl),
      entryCount: Value(entryCount),
      remindersDone: Value(remindersDone),
      remindersSkipped: Value(remindersSkipped),
      remindersMissed: Value(remindersMissed),
      goalMet: Value(goalMet),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DailySummaryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailySummaryRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDate: serializer.fromJson<String>(json['localDate']),
      totalMl: serializer.fromJson<int>(json['totalMl']),
      targetMl: serializer.fromJson<int>(json['targetMl']),
      entryCount: serializer.fromJson<int>(json['entryCount']),
      remindersDone: serializer.fromJson<int>(json['remindersDone']),
      remindersSkipped: serializer.fromJson<int>(json['remindersSkipped']),
      remindersMissed: serializer.fromJson<int>(json['remindersMissed']),
      goalMet: serializer.fromJson<bool>(json['goalMet']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDate': serializer.toJson<String>(localDate),
      'totalMl': serializer.toJson<int>(totalMl),
      'targetMl': serializer.toJson<int>(targetMl),
      'entryCount': serializer.toJson<int>(entryCount),
      'remindersDone': serializer.toJson<int>(remindersDone),
      'remindersSkipped': serializer.toJson<int>(remindersSkipped),
      'remindersMissed': serializer.toJson<int>(remindersMissed),
      'goalMet': serializer.toJson<bool>(goalMet),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DailySummaryRow copyWith({
    String? id,
    String? profileId,
    String? localDate,
    int? totalMl,
    int? targetMl,
    int? entryCount,
    int? remindersDone,
    int? remindersSkipped,
    int? remindersMissed,
    bool? goalMet,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DailySummaryRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDate: localDate ?? this.localDate,
    totalMl: totalMl ?? this.totalMl,
    targetMl: targetMl ?? this.targetMl,
    entryCount: entryCount ?? this.entryCount,
    remindersDone: remindersDone ?? this.remindersDone,
    remindersSkipped: remindersSkipped ?? this.remindersSkipped,
    remindersMissed: remindersMissed ?? this.remindersMissed,
    goalMet: goalMet ?? this.goalMet,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DailySummaryRow copyWithCompanion(DailySummariesCompanion data) {
    return DailySummaryRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      totalMl: data.totalMl.present ? data.totalMl.value : this.totalMl,
      targetMl: data.targetMl.present ? data.targetMl.value : this.targetMl,
      entryCount: data.entryCount.present
          ? data.entryCount.value
          : this.entryCount,
      remindersDone: data.remindersDone.present
          ? data.remindersDone.value
          : this.remindersDone,
      remindersSkipped: data.remindersSkipped.present
          ? data.remindersSkipped.value
          : this.remindersSkipped,
      remindersMissed: data.remindersMissed.present
          ? data.remindersMissed.value
          : this.remindersMissed,
      goalMet: data.goalMet.present ? data.goalMet.value : this.goalMet,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailySummaryRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDate: $localDate, ')
          ..write('totalMl: $totalMl, ')
          ..write('targetMl: $targetMl, ')
          ..write('entryCount: $entryCount, ')
          ..write('remindersDone: $remindersDone, ')
          ..write('remindersSkipped: $remindersSkipped, ')
          ..write('remindersMissed: $remindersMissed, ')
          ..write('goalMet: $goalMet, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDate,
    totalMl,
    targetMl,
    entryCount,
    remindersDone,
    remindersSkipped,
    remindersMissed,
    goalMet,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailySummaryRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDate == this.localDate &&
          other.totalMl == this.totalMl &&
          other.targetMl == this.targetMl &&
          other.entryCount == this.entryCount &&
          other.remindersDone == this.remindersDone &&
          other.remindersSkipped == this.remindersSkipped &&
          other.remindersMissed == this.remindersMissed &&
          other.goalMet == this.goalMet &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DailySummariesCompanion extends UpdateCompanion<DailySummaryRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDate;
  final Value<int> totalMl;
  final Value<int> targetMl;
  final Value<int> entryCount;
  final Value<int> remindersDone;
  final Value<int> remindersSkipped;
  final Value<int> remindersMissed;
  final Value<bool> goalMet;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DailySummariesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDate = const Value.absent(),
    this.totalMl = const Value.absent(),
    this.targetMl = const Value.absent(),
    this.entryCount = const Value.absent(),
    this.remindersDone = const Value.absent(),
    this.remindersSkipped = const Value.absent(),
    this.remindersMissed = const Value.absent(),
    this.goalMet = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailySummariesCompanion.insert({
    required String id,
    required String profileId,
    required String localDate,
    this.totalMl = const Value.absent(),
    required int targetMl,
    this.entryCount = const Value.absent(),
    this.remindersDone = const Value.absent(),
    this.remindersSkipped = const Value.absent(),
    this.remindersMissed = const Value.absent(),
    this.goalMet = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDate = Value(localDate),
       targetMl = Value(targetMl),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DailySummaryRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDate,
    Expression<int>? totalMl,
    Expression<int>? targetMl,
    Expression<int>? entryCount,
    Expression<int>? remindersDone,
    Expression<int>? remindersSkipped,
    Expression<int>? remindersMissed,
    Expression<bool>? goalMet,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDate != null) 'local_date': localDate,
      if (totalMl != null) 'total_ml': totalMl,
      if (targetMl != null) 'target_ml': targetMl,
      if (entryCount != null) 'entry_count': entryCount,
      if (remindersDone != null) 'reminders_done': remindersDone,
      if (remindersSkipped != null) 'reminders_skipped': remindersSkipped,
      if (remindersMissed != null) 'reminders_missed': remindersMissed,
      if (goalMet != null) 'goal_met': goalMet,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailySummariesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDate,
    Value<int>? totalMl,
    Value<int>? targetMl,
    Value<int>? entryCount,
    Value<int>? remindersDone,
    Value<int>? remindersSkipped,
    Value<int>? remindersMissed,
    Value<bool>? goalMet,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DailySummariesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDate: localDate ?? this.localDate,
      totalMl: totalMl ?? this.totalMl,
      targetMl: targetMl ?? this.targetMl,
      entryCount: entryCount ?? this.entryCount,
      remindersDone: remindersDone ?? this.remindersDone,
      remindersSkipped: remindersSkipped ?? this.remindersSkipped,
      remindersMissed: remindersMissed ?? this.remindersMissed,
      goalMet: goalMet ?? this.goalMet,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (totalMl.present) {
      map['total_ml'] = Variable<int>(totalMl.value);
    }
    if (targetMl.present) {
      map['target_ml'] = Variable<int>(targetMl.value);
    }
    if (entryCount.present) {
      map['entry_count'] = Variable<int>(entryCount.value);
    }
    if (remindersDone.present) {
      map['reminders_done'] = Variable<int>(remindersDone.value);
    }
    if (remindersSkipped.present) {
      map['reminders_skipped'] = Variable<int>(remindersSkipped.value);
    }
    if (remindersMissed.present) {
      map['reminders_missed'] = Variable<int>(remindersMissed.value);
    }
    if (goalMet.present) {
      map['goal_met'] = Variable<bool>(goalMet.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailySummariesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDate: $localDate, ')
          ..write('totalMl: $totalMl, ')
          ..write('targetMl: $targetMl, ')
          ..write('entryCount: $entryCount, ')
          ..write('remindersDone: $remindersDone, ')
          ..write('remindersSkipped: $remindersSkipped, ')
          ..write('remindersMissed: $remindersMissed, ')
          ..write('goalMet: $goalMet, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserPreferencesTable extends UserPreferences
    with TableInfo<$UserPreferencesTable, UserPreferencesRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _localeCodeMeta = const VerificationMeta(
    'localeCode',
  );
  @override
  late final GeneratedColumn<String> localeCode = GeneratedColumn<String>(
    'locale_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _use24hMeta = const VerificationMeta('use24h');
  @override
  late final GeneratedColumn<bool> use24h = GeneratedColumn<bool>(
    'use24h',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("use24h" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _permissionGuideSeenMeta =
      const VerificationMeta('permissionGuideSeen');
  @override
  late final GeneratedColumn<bool> permissionGuideSeen = GeneratedColumn<bool>(
    'permission_guide_seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("permission_guide_seen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastReconciledDateMeta =
      const VerificationMeta('lastReconciledDate');
  @override
  late final GeneratedColumn<String> lastReconciledDate =
      GeneratedColumn<String>(
        'last_reconciled_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastPulledAtMeta = const VerificationMeta(
    'lastPulledAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPulledAt = GeneratedColumn<DateTime>(
    'last_pulled_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shareUsageStatsMeta = const VerificationMeta(
    'shareUsageStats',
  );
  @override
  late final GeneratedColumn<bool> shareUsageStats = GeneratedColumn<bool>(
    'share_usage_stats',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("share_usage_stats" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _installIdMeta = const VerificationMeta(
    'installId',
  );
  @override
  late final GeneratedColumn<String> installId = GeneratedColumn<String>(
    'install_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPingDateMeta = const VerificationMeta(
    'lastPingDate',
  );
  @override
  late final GeneratedColumn<String> lastPingDate = GeneratedColumn<String>(
    'last_ping_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastUpdateCheckAtMeta = const VerificationMeta(
    'lastUpdateCheckAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdateCheckAt =
      GeneratedColumn<DateTime>(
        'last_update_check_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _skippedUpdateVersionMeta =
      const VerificationMeta('skippedUpdateVersion');
  @override
  late final GeneratedColumn<String> skippedUpdateVersion =
      GeneratedColumn<String>(
        'skipped_update_version',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _alarmSoundUriMeta = const VerificationMeta(
    'alarmSoundUri',
  );
  @override
  late final GeneratedColumn<String> alarmSoundUri = GeneratedColumn<String>(
    'alarm_sound_uri',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alarmSoundNameMeta = const VerificationMeta(
    'alarmSoundName',
  );
  @override
  late final GeneratedColumn<String> alarmSoundName = GeneratedColumn<String>(
    'alarm_sound_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    themeMode,
    localeCode,
    use24h,
    permissionGuideSeen,
    lastReconciledDate,
    lastPulledAt,
    shareUsageStats,
    installId,
    lastPingDate,
    lastUpdateCheckAt,
    skippedUpdateVersion,
    alarmSoundUri,
    alarmSoundName,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPreferencesRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('locale_code')) {
      context.handle(
        _localeCodeMeta,
        localeCode.isAcceptableOrUnknown(data['locale_code']!, _localeCodeMeta),
      );
    }
    if (data.containsKey('use24h')) {
      context.handle(
        _use24hMeta,
        use24h.isAcceptableOrUnknown(data['use24h']!, _use24hMeta),
      );
    }
    if (data.containsKey('permission_guide_seen')) {
      context.handle(
        _permissionGuideSeenMeta,
        permissionGuideSeen.isAcceptableOrUnknown(
          data['permission_guide_seen']!,
          _permissionGuideSeenMeta,
        ),
      );
    }
    if (data.containsKey('last_reconciled_date')) {
      context.handle(
        _lastReconciledDateMeta,
        lastReconciledDate.isAcceptableOrUnknown(
          data['last_reconciled_date']!,
          _lastReconciledDateMeta,
        ),
      );
    }
    if (data.containsKey('last_pulled_at')) {
      context.handle(
        _lastPulledAtMeta,
        lastPulledAt.isAcceptableOrUnknown(
          data['last_pulled_at']!,
          _lastPulledAtMeta,
        ),
      );
    }
    if (data.containsKey('share_usage_stats')) {
      context.handle(
        _shareUsageStatsMeta,
        shareUsageStats.isAcceptableOrUnknown(
          data['share_usage_stats']!,
          _shareUsageStatsMeta,
        ),
      );
    }
    if (data.containsKey('install_id')) {
      context.handle(
        _installIdMeta,
        installId.isAcceptableOrUnknown(data['install_id']!, _installIdMeta),
      );
    }
    if (data.containsKey('last_ping_date')) {
      context.handle(
        _lastPingDateMeta,
        lastPingDate.isAcceptableOrUnknown(
          data['last_ping_date']!,
          _lastPingDateMeta,
        ),
      );
    }
    if (data.containsKey('last_update_check_at')) {
      context.handle(
        _lastUpdateCheckAtMeta,
        lastUpdateCheckAt.isAcceptableOrUnknown(
          data['last_update_check_at']!,
          _lastUpdateCheckAtMeta,
        ),
      );
    }
    if (data.containsKey('skipped_update_version')) {
      context.handle(
        _skippedUpdateVersionMeta,
        skippedUpdateVersion.isAcceptableOrUnknown(
          data['skipped_update_version']!,
          _skippedUpdateVersionMeta,
        ),
      );
    }
    if (data.containsKey('alarm_sound_uri')) {
      context.handle(
        _alarmSoundUriMeta,
        alarmSoundUri.isAcceptableOrUnknown(
          data['alarm_sound_uri']!,
          _alarmSoundUriMeta,
        ),
      );
    }
    if (data.containsKey('alarm_sound_name')) {
      context.handle(
        _alarmSoundNameMeta,
        alarmSoundName.isAcceptableOrUnknown(
          data['alarm_sound_name']!,
          _alarmSoundNameMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId},
  ];
  @override
  UserPreferencesRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPreferencesRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      localeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale_code'],
      )!,
      use24h: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}use24h'],
      )!,
      permissionGuideSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}permission_guide_seen'],
      )!,
      lastReconciledDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_reconciled_date'],
      ),
      lastPulledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_pulled_at'],
      ),
      shareUsageStats: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}share_usage_stats'],
      )!,
      installId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}install_id'],
      ),
      lastPingDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_ping_date'],
      ),
      lastUpdateCheckAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_update_check_at'],
      ),
      skippedUpdateVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skipped_update_version'],
      ),
      alarmSoundUri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alarm_sound_uri'],
      ),
      alarmSoundName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alarm_sound_name'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserPreferencesTable createAlias(String alias) {
    return $UserPreferencesTable(attachedDatabase, alias);
  }
}

class UserPreferencesRow extends DataClass
    implements Insertable<UserPreferencesRow> {
  final String id;
  final String profileId;

  /// `system` | `light` | `dark`
  final String themeMode;

  /// `system` | `en` | `hi`
  final String localeCode;
  final bool use24h;
  final bool permissionGuideSeen;
  final String? lastReconciledDate;
  final DateTime? lastPulledAt;

  /// User consent for the anonymous daily usage ping.
  final bool shareUsageStats;

  /// Random id used only for the anonymous ping; not linked to the profile
  /// or account. Cleared (and a new one made) when the user opts out.
  final String? installId;

  /// Local date (yyyy-MM-dd) of the last successful usage ping.
  final String? lastPingDate;
  final DateTime? lastUpdateCheckAt;

  /// Release the user chose to ignore ("Later").
  final String? skippedUpdateVersion;

  /// Android: alarm tone chosen by the user (content URI) and its display
  /// name. Null means the phone's default alarm tone. Device-specific, so
  /// never synced.
  final String? alarmSoundUri;
  final String? alarmSoundName;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserPreferencesRow({
    required this.id,
    required this.profileId,
    required this.themeMode,
    required this.localeCode,
    required this.use24h,
    required this.permissionGuideSeen,
    this.lastReconciledDate,
    this.lastPulledAt,
    required this.shareUsageStats,
    this.installId,
    this.lastPingDate,
    this.lastUpdateCheckAt,
    this.skippedUpdateVersion,
    this.alarmSoundUri,
    this.alarmSoundName,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['theme_mode'] = Variable<String>(themeMode);
    map['locale_code'] = Variable<String>(localeCode);
    map['use24h'] = Variable<bool>(use24h);
    map['permission_guide_seen'] = Variable<bool>(permissionGuideSeen);
    if (!nullToAbsent || lastReconciledDate != null) {
      map['last_reconciled_date'] = Variable<String>(lastReconciledDate);
    }
    if (!nullToAbsent || lastPulledAt != null) {
      map['last_pulled_at'] = Variable<DateTime>(lastPulledAt);
    }
    map['share_usage_stats'] = Variable<bool>(shareUsageStats);
    if (!nullToAbsent || installId != null) {
      map['install_id'] = Variable<String>(installId);
    }
    if (!nullToAbsent || lastPingDate != null) {
      map['last_ping_date'] = Variable<String>(lastPingDate);
    }
    if (!nullToAbsent || lastUpdateCheckAt != null) {
      map['last_update_check_at'] = Variable<DateTime>(lastUpdateCheckAt);
    }
    if (!nullToAbsent || skippedUpdateVersion != null) {
      map['skipped_update_version'] = Variable<String>(skippedUpdateVersion);
    }
    if (!nullToAbsent || alarmSoundUri != null) {
      map['alarm_sound_uri'] = Variable<String>(alarmSoundUri);
    }
    if (!nullToAbsent || alarmSoundName != null) {
      map['alarm_sound_name'] = Variable<String>(alarmSoundName);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserPreferencesCompanion toCompanion(bool nullToAbsent) {
    return UserPreferencesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      themeMode: Value(themeMode),
      localeCode: Value(localeCode),
      use24h: Value(use24h),
      permissionGuideSeen: Value(permissionGuideSeen),
      lastReconciledDate: lastReconciledDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReconciledDate),
      lastPulledAt: lastPulledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPulledAt),
      shareUsageStats: Value(shareUsageStats),
      installId: installId == null && nullToAbsent
          ? const Value.absent()
          : Value(installId),
      lastPingDate: lastPingDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPingDate),
      lastUpdateCheckAt: lastUpdateCheckAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUpdateCheckAt),
      skippedUpdateVersion: skippedUpdateVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(skippedUpdateVersion),
      alarmSoundUri: alarmSoundUri == null && nullToAbsent
          ? const Value.absent()
          : Value(alarmSoundUri),
      alarmSoundName: alarmSoundName == null && nullToAbsent
          ? const Value.absent()
          : Value(alarmSoundName),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserPreferencesRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPreferencesRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      localeCode: serializer.fromJson<String>(json['localeCode']),
      use24h: serializer.fromJson<bool>(json['use24h']),
      permissionGuideSeen: serializer.fromJson<bool>(
        json['permissionGuideSeen'],
      ),
      lastReconciledDate: serializer.fromJson<String?>(
        json['lastReconciledDate'],
      ),
      lastPulledAt: serializer.fromJson<DateTime?>(json['lastPulledAt']),
      shareUsageStats: serializer.fromJson<bool>(json['shareUsageStats']),
      installId: serializer.fromJson<String?>(json['installId']),
      lastPingDate: serializer.fromJson<String?>(json['lastPingDate']),
      lastUpdateCheckAt: serializer.fromJson<DateTime?>(
        json['lastUpdateCheckAt'],
      ),
      skippedUpdateVersion: serializer.fromJson<String?>(
        json['skippedUpdateVersion'],
      ),
      alarmSoundUri: serializer.fromJson<String?>(json['alarmSoundUri']),
      alarmSoundName: serializer.fromJson<String?>(json['alarmSoundName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'themeMode': serializer.toJson<String>(themeMode),
      'localeCode': serializer.toJson<String>(localeCode),
      'use24h': serializer.toJson<bool>(use24h),
      'permissionGuideSeen': serializer.toJson<bool>(permissionGuideSeen),
      'lastReconciledDate': serializer.toJson<String?>(lastReconciledDate),
      'lastPulledAt': serializer.toJson<DateTime?>(lastPulledAt),
      'shareUsageStats': serializer.toJson<bool>(shareUsageStats),
      'installId': serializer.toJson<String?>(installId),
      'lastPingDate': serializer.toJson<String?>(lastPingDate),
      'lastUpdateCheckAt': serializer.toJson<DateTime?>(lastUpdateCheckAt),
      'skippedUpdateVersion': serializer.toJson<String?>(skippedUpdateVersion),
      'alarmSoundUri': serializer.toJson<String?>(alarmSoundUri),
      'alarmSoundName': serializer.toJson<String?>(alarmSoundName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserPreferencesRow copyWith({
    String? id,
    String? profileId,
    String? themeMode,
    String? localeCode,
    bool? use24h,
    bool? permissionGuideSeen,
    Value<String?> lastReconciledDate = const Value.absent(),
    Value<DateTime?> lastPulledAt = const Value.absent(),
    bool? shareUsageStats,
    Value<String?> installId = const Value.absent(),
    Value<String?> lastPingDate = const Value.absent(),
    Value<DateTime?> lastUpdateCheckAt = const Value.absent(),
    Value<String?> skippedUpdateVersion = const Value.absent(),
    Value<String?> alarmSoundUri = const Value.absent(),
    Value<String?> alarmSoundName = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserPreferencesRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    themeMode: themeMode ?? this.themeMode,
    localeCode: localeCode ?? this.localeCode,
    use24h: use24h ?? this.use24h,
    permissionGuideSeen: permissionGuideSeen ?? this.permissionGuideSeen,
    lastReconciledDate: lastReconciledDate.present
        ? lastReconciledDate.value
        : this.lastReconciledDate,
    lastPulledAt: lastPulledAt.present ? lastPulledAt.value : this.lastPulledAt,
    shareUsageStats: shareUsageStats ?? this.shareUsageStats,
    installId: installId.present ? installId.value : this.installId,
    lastPingDate: lastPingDate.present ? lastPingDate.value : this.lastPingDate,
    lastUpdateCheckAt: lastUpdateCheckAt.present
        ? lastUpdateCheckAt.value
        : this.lastUpdateCheckAt,
    skippedUpdateVersion: skippedUpdateVersion.present
        ? skippedUpdateVersion.value
        : this.skippedUpdateVersion,
    alarmSoundUri: alarmSoundUri.present
        ? alarmSoundUri.value
        : this.alarmSoundUri,
    alarmSoundName: alarmSoundName.present
        ? alarmSoundName.value
        : this.alarmSoundName,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserPreferencesRow copyWithCompanion(UserPreferencesCompanion data) {
    return UserPreferencesRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      localeCode: data.localeCode.present
          ? data.localeCode.value
          : this.localeCode,
      use24h: data.use24h.present ? data.use24h.value : this.use24h,
      permissionGuideSeen: data.permissionGuideSeen.present
          ? data.permissionGuideSeen.value
          : this.permissionGuideSeen,
      lastReconciledDate: data.lastReconciledDate.present
          ? data.lastReconciledDate.value
          : this.lastReconciledDate,
      lastPulledAt: data.lastPulledAt.present
          ? data.lastPulledAt.value
          : this.lastPulledAt,
      shareUsageStats: data.shareUsageStats.present
          ? data.shareUsageStats.value
          : this.shareUsageStats,
      installId: data.installId.present ? data.installId.value : this.installId,
      lastPingDate: data.lastPingDate.present
          ? data.lastPingDate.value
          : this.lastPingDate,
      lastUpdateCheckAt: data.lastUpdateCheckAt.present
          ? data.lastUpdateCheckAt.value
          : this.lastUpdateCheckAt,
      skippedUpdateVersion: data.skippedUpdateVersion.present
          ? data.skippedUpdateVersion.value
          : this.skippedUpdateVersion,
      alarmSoundUri: data.alarmSoundUri.present
          ? data.alarmSoundUri.value
          : this.alarmSoundUri,
      alarmSoundName: data.alarmSoundName.present
          ? data.alarmSoundName.value
          : this.alarmSoundName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('themeMode: $themeMode, ')
          ..write('localeCode: $localeCode, ')
          ..write('use24h: $use24h, ')
          ..write('permissionGuideSeen: $permissionGuideSeen, ')
          ..write('lastReconciledDate: $lastReconciledDate, ')
          ..write('lastPulledAt: $lastPulledAt, ')
          ..write('shareUsageStats: $shareUsageStats, ')
          ..write('installId: $installId, ')
          ..write('lastPingDate: $lastPingDate, ')
          ..write('lastUpdateCheckAt: $lastUpdateCheckAt, ')
          ..write('skippedUpdateVersion: $skippedUpdateVersion, ')
          ..write('alarmSoundUri: $alarmSoundUri, ')
          ..write('alarmSoundName: $alarmSoundName, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    themeMode,
    localeCode,
    use24h,
    permissionGuideSeen,
    lastReconciledDate,
    lastPulledAt,
    shareUsageStats,
    installId,
    lastPingDate,
    lastUpdateCheckAt,
    skippedUpdateVersion,
    alarmSoundUri,
    alarmSoundName,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPreferencesRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.themeMode == this.themeMode &&
          other.localeCode == this.localeCode &&
          other.use24h == this.use24h &&
          other.permissionGuideSeen == this.permissionGuideSeen &&
          other.lastReconciledDate == this.lastReconciledDate &&
          other.lastPulledAt == this.lastPulledAt &&
          other.shareUsageStats == this.shareUsageStats &&
          other.installId == this.installId &&
          other.lastPingDate == this.lastPingDate &&
          other.lastUpdateCheckAt == this.lastUpdateCheckAt &&
          other.skippedUpdateVersion == this.skippedUpdateVersion &&
          other.alarmSoundUri == this.alarmSoundUri &&
          other.alarmSoundName == this.alarmSoundName &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserPreferencesCompanion extends UpdateCompanion<UserPreferencesRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> themeMode;
  final Value<String> localeCode;
  final Value<bool> use24h;
  final Value<bool> permissionGuideSeen;
  final Value<String?> lastReconciledDate;
  final Value<DateTime?> lastPulledAt;
  final Value<bool> shareUsageStats;
  final Value<String?> installId;
  final Value<String?> lastPingDate;
  final Value<DateTime?> lastUpdateCheckAt;
  final Value<String?> skippedUpdateVersion;
  final Value<String?> alarmSoundUri;
  final Value<String?> alarmSoundName;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserPreferencesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.use24h = const Value.absent(),
    this.permissionGuideSeen = const Value.absent(),
    this.lastReconciledDate = const Value.absent(),
    this.lastPulledAt = const Value.absent(),
    this.shareUsageStats = const Value.absent(),
    this.installId = const Value.absent(),
    this.lastPingDate = const Value.absent(),
    this.lastUpdateCheckAt = const Value.absent(),
    this.skippedUpdateVersion = const Value.absent(),
    this.alarmSoundUri = const Value.absent(),
    this.alarmSoundName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserPreferencesCompanion.insert({
    required String id,
    required String profileId,
    this.themeMode = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.use24h = const Value.absent(),
    this.permissionGuideSeen = const Value.absent(),
    this.lastReconciledDate = const Value.absent(),
    this.lastPulledAt = const Value.absent(),
    this.shareUsageStats = const Value.absent(),
    this.installId = const Value.absent(),
    this.lastPingDate = const Value.absent(),
    this.lastUpdateCheckAt = const Value.absent(),
    this.skippedUpdateVersion = const Value.absent(),
    this.alarmSoundUri = const Value.absent(),
    this.alarmSoundName = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserPreferencesRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? themeMode,
    Expression<String>? localeCode,
    Expression<bool>? use24h,
    Expression<bool>? permissionGuideSeen,
    Expression<String>? lastReconciledDate,
    Expression<DateTime>? lastPulledAt,
    Expression<bool>? shareUsageStats,
    Expression<String>? installId,
    Expression<String>? lastPingDate,
    Expression<DateTime>? lastUpdateCheckAt,
    Expression<String>? skippedUpdateVersion,
    Expression<String>? alarmSoundUri,
    Expression<String>? alarmSoundName,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (themeMode != null) 'theme_mode': themeMode,
      if (localeCode != null) 'locale_code': localeCode,
      if (use24h != null) 'use24h': use24h,
      if (permissionGuideSeen != null)
        'permission_guide_seen': permissionGuideSeen,
      if (lastReconciledDate != null)
        'last_reconciled_date': lastReconciledDate,
      if (lastPulledAt != null) 'last_pulled_at': lastPulledAt,
      if (shareUsageStats != null) 'share_usage_stats': shareUsageStats,
      if (installId != null) 'install_id': installId,
      if (lastPingDate != null) 'last_ping_date': lastPingDate,
      if (lastUpdateCheckAt != null) 'last_update_check_at': lastUpdateCheckAt,
      if (skippedUpdateVersion != null)
        'skipped_update_version': skippedUpdateVersion,
      if (alarmSoundUri != null) 'alarm_sound_uri': alarmSoundUri,
      if (alarmSoundName != null) 'alarm_sound_name': alarmSoundName,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserPreferencesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? themeMode,
    Value<String>? localeCode,
    Value<bool>? use24h,
    Value<bool>? permissionGuideSeen,
    Value<String?>? lastReconciledDate,
    Value<DateTime?>? lastPulledAt,
    Value<bool>? shareUsageStats,
    Value<String?>? installId,
    Value<String?>? lastPingDate,
    Value<DateTime?>? lastUpdateCheckAt,
    Value<String?>? skippedUpdateVersion,
    Value<String?>? alarmSoundUri,
    Value<String?>? alarmSoundName,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserPreferencesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      use24h: use24h ?? this.use24h,
      permissionGuideSeen: permissionGuideSeen ?? this.permissionGuideSeen,
      lastReconciledDate: lastReconciledDate ?? this.lastReconciledDate,
      lastPulledAt: lastPulledAt ?? this.lastPulledAt,
      shareUsageStats: shareUsageStats ?? this.shareUsageStats,
      installId: installId ?? this.installId,
      lastPingDate: lastPingDate ?? this.lastPingDate,
      lastUpdateCheckAt: lastUpdateCheckAt ?? this.lastUpdateCheckAt,
      skippedUpdateVersion: skippedUpdateVersion ?? this.skippedUpdateVersion,
      alarmSoundUri: alarmSoundUri ?? this.alarmSoundUri,
      alarmSoundName: alarmSoundName ?? this.alarmSoundName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (localeCode.present) {
      map['locale_code'] = Variable<String>(localeCode.value);
    }
    if (use24h.present) {
      map['use24h'] = Variable<bool>(use24h.value);
    }
    if (permissionGuideSeen.present) {
      map['permission_guide_seen'] = Variable<bool>(permissionGuideSeen.value);
    }
    if (lastReconciledDate.present) {
      map['last_reconciled_date'] = Variable<String>(lastReconciledDate.value);
    }
    if (lastPulledAt.present) {
      map['last_pulled_at'] = Variable<DateTime>(lastPulledAt.value);
    }
    if (shareUsageStats.present) {
      map['share_usage_stats'] = Variable<bool>(shareUsageStats.value);
    }
    if (installId.present) {
      map['install_id'] = Variable<String>(installId.value);
    }
    if (lastPingDate.present) {
      map['last_ping_date'] = Variable<String>(lastPingDate.value);
    }
    if (lastUpdateCheckAt.present) {
      map['last_update_check_at'] = Variable<DateTime>(lastUpdateCheckAt.value);
    }
    if (skippedUpdateVersion.present) {
      map['skipped_update_version'] = Variable<String>(
        skippedUpdateVersion.value,
      );
    }
    if (alarmSoundUri.present) {
      map['alarm_sound_uri'] = Variable<String>(alarmSoundUri.value);
    }
    if (alarmSoundName.present) {
      map['alarm_sound_name'] = Variable<String>(alarmSoundName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('themeMode: $themeMode, ')
          ..write('localeCode: $localeCode, ')
          ..write('use24h: $use24h, ')
          ..write('permissionGuideSeen: $permissionGuideSeen, ')
          ..write('lastReconciledDate: $lastReconciledDate, ')
          ..write('lastPulledAt: $lastPulledAt, ')
          ..write('shareUsageStats: $shareUsageStats, ')
          ..write('installId: $installId, ')
          ..write('lastPingDate: $lastPingDate, ')
          ..write('lastUpdateCheckAt: $lastUpdateCheckAt, ')
          ..write('skippedUpdateVersion: $skippedUpdateVersion, ')
          ..write('alarmSoundUri: $alarmSoundUri, ')
          ..write('alarmSoundName: $alarmSoundName, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityTableMeta = const VerificationMeta(
    'entityTable',
  );
  @override
  late final GeneratedColumn<String> entityTable = GeneratedColumn<String>(
    'entity_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<String> rowId = GeneratedColumn<String>(
    'row_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queuedAtMeta = const VerificationMeta(
    'queuedAt',
  );
  @override
  late final GeneratedColumn<DateTime> queuedAt = GeneratedColumn<DateTime>(
    'queued_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityTable,
    rowId,
    queuedAt,
    attempts,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_table')) {
      context.handle(
        _entityTableMeta,
        entityTable.isAcceptableOrUnknown(
          data['entity_table']!,
          _entityTableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entityTableMeta);
    }
    if (data.containsKey('row_id')) {
      context.handle(
        _rowIdMeta,
        rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rowIdMeta);
    }
    if (data.containsKey('queued_at')) {
      context.handle(
        _queuedAtMeta,
        queuedAt.isAcceptableOrUnknown(data['queued_at']!, _queuedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_queuedAtMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {entityTable, rowId},
  ];
  @override
  SyncQueueRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_table'],
      )!,
      rowId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}row_id'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueRow extends DataClass implements Insertable<SyncQueueRow> {
  final int id;
  final String entityTable;
  final String rowId;
  final DateTime queuedAt;
  final int attempts;
  final String? lastError;
  const SyncQueueRow({
    required this.id,
    required this.entityTable,
    required this.rowId,
    required this.queuedAt,
    required this.attempts,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_table'] = Variable<String>(entityTable);
    map['row_id'] = Variable<String>(rowId);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      entityTable: Value(entityTable),
      rowId: Value(rowId),
      queuedAt: Value(queuedAt),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SyncQueueRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueRow(
      id: serializer.fromJson<int>(json['id']),
      entityTable: serializer.fromJson<String>(json['entityTable']),
      rowId: serializer.fromJson<String>(json['rowId']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityTable': serializer.toJson<String>(entityTable),
      'rowId': serializer.toJson<String>(rowId),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SyncQueueRow copyWith({
    int? id,
    String? entityTable,
    String? rowId,
    DateTime? queuedAt,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
  }) => SyncQueueRow(
    id: id ?? this.id,
    entityTable: entityTable ?? this.entityTable,
    rowId: rowId ?? this.rowId,
    queuedAt: queuedAt ?? this.queuedAt,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  SyncQueueRow copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueRow(
      id: data.id.present ? data.id.value : this.id,
      entityTable: data.entityTable.present
          ? data.entityTable.value
          : this.entityTable,
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueRow(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('rowId: $rowId, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, entityTable, rowId, queuedAt, attempts, lastError);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueRow &&
          other.id == this.id &&
          other.entityTable == this.entityTable &&
          other.rowId == this.rowId &&
          other.queuedAt == this.queuedAt &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueRow> {
  final Value<int> id;
  final Value<String> entityTable;
  final Value<String> rowId;
  final Value<DateTime> queuedAt;
  final Value<int> attempts;
  final Value<String?> lastError;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.entityTable = const Value.absent(),
    this.rowId = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String entityTable,
    required String rowId,
    required DateTime queuedAt,
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
  }) : entityTable = Value(entityTable),
       rowId = Value(rowId),
       queuedAt = Value(queuedAt);
  static Insertable<SyncQueueRow> custom({
    Expression<int>? id,
    Expression<String>? entityTable,
    Expression<String>? rowId,
    Expression<DateTime>? queuedAt,
    Expression<int>? attempts,
    Expression<String>? lastError,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityTable != null) 'entity_table': entityTable,
      if (rowId != null) 'row_id': rowId,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? entityTable,
    Value<String>? rowId,
    Value<DateTime>? queuedAt,
    Value<int>? attempts,
    Value<String?>? lastError,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      entityTable: entityTable ?? this.entityTable,
      rowId: rowId ?? this.rowId,
      queuedAt: queuedAt ?? this.queuedAt,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityTable.present) {
      map['entity_table'] = Variable<String>(entityTable.value);
    }
    if (rowId.present) {
      map['row_id'] = Variable<String>(rowId.value);
    }
    if (queuedAt.present) {
      map['queued_at'] = Variable<DateTime>(queuedAt.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('entityTable: $entityTable, ')
          ..write('rowId: $rowId, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $HydrationSettingsTable hydrationSettings =
      $HydrationSettingsTable(this);
  late final $ReminderSchedulesTable reminderSchedules =
      $ReminderSchedulesTable(this);
  late final $ContainersTable containers = $ContainersTable(this);
  late final $WaterLogsTable waterLogs = $WaterLogsTable(this);
  late final $ReminderEventsTable reminderEvents = $ReminderEventsTable(this);
  late final $DailySummariesTable dailySummaries = $DailySummariesTable(this);
  late final $UserPreferencesTable userPreferences = $UserPreferencesTable(
    this,
  );
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    hydrationSettings,
    reminderSchedules,
    containers,
    waterLogs,
    reminderEvents,
    dailySummaries,
    userPreferences,
    syncQueue,
  ];
}

typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  Value<String?> remoteUserId,
  Value<String?> displayName,
  Value<int?> age,
  Value<double?> weightKg,
  Value<String?> country,
  Value<String?> timeZone,
  Value<bool> isGuest,
  Value<bool> onboardingCompleted,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<String?> remoteUserId,
  Value<String?> displayName,
  Value<int?> age,
  Value<double?> weightKg,
  Value<String?> country,
  Value<String?> timeZone,
  Value<bool> isGuest,
  Value<bool> onboardingCompleted,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$ProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow> {
  $$ProfilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $HydrationSettingsTable,
    List<HydrationSettingsRow>
  >
  _hydrationSettingsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hydrationSettings,
        aliasName: 'profiles__id__hydration_settings__profile_id',
      );

  $$HydrationSettingsTableProcessedTableManager get hydrationSettingsRefs {
    final manager = $$HydrationSettingsTableTableManager(
      $_db,
      $_db.hydrationSettings,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hydrationSettingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReminderSchedulesTable, List<ReminderScheduleRow>>
  _reminderSchedulesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.reminderSchedules,
        aliasName: 'profiles__id__reminder_schedules__profile_id',
      );

  $$ReminderSchedulesTableProcessedTableManager get reminderSchedulesRefs {
    final manager = $$ReminderSchedulesTableTableManager(
      $_db,
      $_db.reminderSchedules,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _reminderSchedulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ContainersTable, List<ContainerRow>>
  _containersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.containers,
    aliasName: 'profiles__id__containers__profile_id',
  );

  $$ContainersTableProcessedTableManager get containersRefs {
    final manager = $$ContainersTableTableManager(
      $_db,
      $_db.containers,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_containersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WaterLogsTable, List<WaterLogRow>>
  _waterLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.waterLogs,
    aliasName: 'profiles__id__water_logs__profile_id',
  );

  $$WaterLogsTableProcessedTableManager get waterLogsRefs {
    final manager = $$WaterLogsTableTableManager(
      $_db,
      $_db.waterLogs,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_waterLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReminderEventsTable, List<ReminderEventRow>>
  _reminderEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reminderEvents,
    aliasName: 'profiles__id__reminder_events__profile_id',
  );

  $$ReminderEventsTableProcessedTableManager get reminderEventsRefs {
    final manager = $$ReminderEventsTableTableManager(
      $_db,
      $_db.reminderEvents,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reminderEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DailySummariesTable, List<DailySummaryRow>>
  _dailySummariesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dailySummaries,
    aliasName: 'profiles__id__daily_summaries__profile_id',
  );

  $$DailySummariesTableProcessedTableManager get dailySummariesRefs {
    final manager = $$DailySummariesTableTableManager(
      $_db,
      $_db.dailySummaries,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailySummariesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$UserPreferencesTable, List<UserPreferencesRow>>
  _userPreferencesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userPreferences,
    aliasName: 'profiles__id__user_preferences__profile_id',
  );

  $$UserPreferencesTableProcessedTableManager get userPreferencesRefs {
    final manager = $$UserPreferencesTableTableManager(
      $_db,
      $_db.userPreferences,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _userPreferencesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteUserId => $composableBuilder(
    column: $table.remoteUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGuest => $composableBuilder(
    column: $table.isGuest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> hydrationSettingsRefs(
    Expression<bool> Function($$HydrationSettingsTableFilterComposer f) f,
  ) {
    final $$HydrationSettingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hydrationSettings,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HydrationSettingsTableFilterComposer(
            $db: $db,
            $table: $db.hydrationSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reminderSchedulesRefs(
    Expression<bool> Function($$ReminderSchedulesTableFilterComposer f) f,
  ) {
    final $$ReminderSchedulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderSchedules,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderSchedulesTableFilterComposer(
            $db: $db,
            $table: $db.reminderSchedules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> containersRefs(
    Expression<bool> Function($$ContainersTableFilterComposer f) f,
  ) {
    final $$ContainersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.containers,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContainersTableFilterComposer(
            $db: $db,
            $table: $db.containers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> waterLogsRefs(
    Expression<bool> Function($$WaterLogsTableFilterComposer f) f,
  ) {
    final $$WaterLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.waterLogs,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WaterLogsTableFilterComposer(
            $db: $db,
            $table: $db.waterLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reminderEventsRefs(
    Expression<bool> Function($$ReminderEventsTableFilterComposer f) f,
  ) {
    final $$ReminderEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderEvents,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderEventsTableFilterComposer(
            $db: $db,
            $table: $db.reminderEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dailySummariesRefs(
    Expression<bool> Function($$DailySummariesTableFilterComposer f) f,
  ) {
    final $$DailySummariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailySummaries,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailySummariesTableFilterComposer(
            $db: $db,
            $table: $db.dailySummaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> userPreferencesRefs(
    Expression<bool> Function($$UserPreferencesTableFilterComposer f) f,
  ) {
    final $$UserPreferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userPreferences,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserPreferencesTableFilterComposer(
            $db: $db,
            $table: $db.userPreferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteUserId => $composableBuilder(
    column: $table.remoteUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGuest => $composableBuilder(
    column: $table.isGuest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get remoteUserId => $composableBuilder(
    column: $table.remoteUserId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<bool> get isGuest =>
      $composableBuilder(column: $table.isGuest, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> hydrationSettingsRefs<T extends Object>(
    Expression<T> Function($$HydrationSettingsTableAnnotationComposer a) f,
  ) {
    final $$HydrationSettingsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hydrationSettings,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HydrationSettingsTableAnnotationComposer(
                $db: $db,
                $table: $db.hydrationSettings,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> reminderSchedulesRefs<T extends Object>(
    Expression<T> Function($$ReminderSchedulesTableAnnotationComposer a) f,
  ) {
    final $$ReminderSchedulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.reminderSchedules,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReminderSchedulesTableAnnotationComposer(
                $db: $db,
                $table: $db.reminderSchedules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> containersRefs<T extends Object>(
    Expression<T> Function($$ContainersTableAnnotationComposer a) f,
  ) {
    final $$ContainersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.containers,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContainersTableAnnotationComposer(
            $db: $db,
            $table: $db.containers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> waterLogsRefs<T extends Object>(
    Expression<T> Function($$WaterLogsTableAnnotationComposer a) f,
  ) {
    final $$WaterLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.waterLogs,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WaterLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.waterLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reminderEventsRefs<T extends Object>(
    Expression<T> Function($$ReminderEventsTableAnnotationComposer a) f,
  ) {
    final $$ReminderEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminderEvents,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReminderEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.reminderEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dailySummariesRefs<T extends Object>(
    Expression<T> Function($$DailySummariesTableAnnotationComposer a) f,
  ) {
    final $$DailySummariesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailySummaries,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailySummariesTableAnnotationComposer(
            $db: $db,
            $table: $db.dailySummaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> userPreferencesRefs<T extends Object>(
    Expression<T> Function($$UserPreferencesTableAnnotationComposer a) f,
  ) {
    final $$UserPreferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userPreferences,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserPreferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.userPreferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          ProfileRow,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (ProfileRow, $$ProfilesTableReferences),
          ProfileRow,
          PrefetchHooks Function({
            bool hydrationSettingsRefs,
            bool reminderSchedulesRefs,
            bool containersRefs,
            bool waterLogsRefs,
            bool reminderEventsRefs,
            bool dailySummariesRefs,
            bool userPreferencesRefs,
          })
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> remoteUserId = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> timeZone = const Value.absent(),
                Value<bool> isGuest = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                remoteUserId: remoteUserId,
                displayName: displayName,
                age: age,
                weightKg: weightKg,
                country: country,
                timeZone: timeZone,
                isGuest: isGuest,
                onboardingCompleted: onboardingCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> remoteUserId = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> timeZone = const Value.absent(),
                Value<bool> isGuest = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                remoteUserId: remoteUserId,
                displayName: displayName,
                age: age,
                weightKg: weightKg,
                country: country,
                timeZone: timeZone,
                isGuest: isGuest,
                onboardingCompleted: onboardingCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, ProfileRow>(table),
                  $$ProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                hydrationSettingsRefs = false,
                reminderSchedulesRefs = false,
                containersRefs = false,
                waterLogsRefs = false,
                reminderEventsRefs = false,
                dailySummariesRefs = false,
                userPreferencesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (hydrationSettingsRefs) db.hydrationSettings,
                    if (reminderSchedulesRefs) db.reminderSchedules,
                    if (containersRefs) db.containers,
                    if (waterLogsRefs) db.waterLogs,
                    if (reminderEventsRefs) db.reminderEvents,
                    if (dailySummariesRefs) db.dailySummaries,
                    if (userPreferencesRefs) db.userPreferences,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (hydrationSettingsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProfileRow,
                          $ProfilesTable,
                          HydrationSettingsRow,
                          $HydrationSettingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._hydrationSettingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).hydrationSettingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (reminderSchedulesRefs)
                        await $_getPrefetchedDataByColumns<
                          ProfileRow,
                          $ProfilesTable,
                          ReminderScheduleRow,
                          $ReminderSchedulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._reminderSchedulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).reminderSchedulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (containersRefs)
                        await $_getPrefetchedDataByColumns<
                          ProfileRow,
                          $ProfilesTable,
                          ContainerRow,
                          $ContainersTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._containersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).containersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (waterLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProfileRow,
                          $ProfilesTable,
                          WaterLogRow,
                          $WaterLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._waterLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).waterLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (reminderEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProfileRow,
                          $ProfilesTable,
                          ReminderEventRow,
                          $ReminderEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._reminderEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).reminderEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (dailySummariesRefs)
                        await $_getPrefetchedDataByColumns<
                          ProfileRow,
                          $ProfilesTable,
                          DailySummaryRow,
                          $DailySummariesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._dailySummariesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).dailySummariesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (userPreferencesRefs)
                        await $_getPrefetchedDataByColumns<
                          ProfileRow,
                          $ProfilesTable,
                          UserPreferencesRow,
                          $UserPreferencesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._userPreferencesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).userPreferencesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      ProfileRow,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (ProfileRow, $$ProfilesTableReferences),
      ProfileRow,
      PrefetchHooks Function({
        bool hydrationSettingsRefs,
        bool reminderSchedulesRefs,
        bool containersRefs,
        bool waterLogsRefs,
        bool reminderEventsRefs,
        bool dailySummariesRefs,
        bool userPreferencesRefs,
      })
    >;
typedef $$HydrationSettingsTableCreateCompanionBuilder =
    HydrationSettingsCompanion Function({
      required String id,
      required String profileId,
      required int dailyTargetMl,
      Value<String> targetSource,
      Value<String?> doctorNote,
      Value<int> reminderAmountMl,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$HydrationSettingsTableUpdateCompanionBuilder =
    HydrationSettingsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<int> dailyTargetMl,
      Value<String> targetSource,
      Value<String?> doctorNote,
      Value<int> reminderAmountMl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$HydrationSettingsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HydrationSettingsTable,
          HydrationSettingsRow
        > {
  $$HydrationSettingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('hydration_settings__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HydrationSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $HydrationSettingsTable> {
  $$HydrationSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyTargetMl => $composableBuilder(
    column: $table.dailyTargetMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetSource => $composableBuilder(
    column: $table.targetSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doctorNote => $composableBuilder(
    column: $table.doctorNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderAmountMl => $composableBuilder(
    column: $table.reminderAmountMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $HydrationSettingsTable> {
  $$HydrationSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyTargetMl => $composableBuilder(
    column: $table.dailyTargetMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetSource => $composableBuilder(
    column: $table.targetSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doctorNote => $composableBuilder(
    column: $table.doctorNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderAmountMl => $composableBuilder(
    column: $table.reminderAmountMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HydrationSettingsTable> {
  $$HydrationSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dailyTargetMl => $composableBuilder(
    column: $table.dailyTargetMl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetSource => $composableBuilder(
    column: $table.targetSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get doctorNote => $composableBuilder(
    column: $table.doctorNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderAmountMl => $composableBuilder(
    column: $table.reminderAmountMl,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HydrationSettingsTable,
          HydrationSettingsRow,
          $$HydrationSettingsTableFilterComposer,
          $$HydrationSettingsTableOrderingComposer,
          $$HydrationSettingsTableAnnotationComposer,
          $$HydrationSettingsTableCreateCompanionBuilder,
          $$HydrationSettingsTableUpdateCompanionBuilder,
          (HydrationSettingsRow, $$HydrationSettingsTableReferences),
          HydrationSettingsRow,
          PrefetchHooks Function({bool profileId})
        > {
  $$HydrationSettingsTableTableManager(
    _$AppDatabase db,
    $HydrationSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HydrationSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HydrationSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HydrationSettingsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<int> dailyTargetMl = const Value.absent(),
                Value<String> targetSource = const Value.absent(),
                Value<String?> doctorNote = const Value.absent(),
                Value<int> reminderAmountMl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HydrationSettingsCompanion(
                id: id,
                profileId: profileId,
                dailyTargetMl: dailyTargetMl,
                targetSource: targetSource,
                doctorNote: doctorNote,
                reminderAmountMl: reminderAmountMl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required int dailyTargetMl,
                Value<String> targetSource = const Value.absent(),
                Value<String?> doctorNote = const Value.absent(),
                Value<int> reminderAmountMl = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => HydrationSettingsCompanion.insert(
                id: id,
                profileId: profileId,
                dailyTargetMl: dailyTargetMl,
                targetSource: targetSource,
                doctorNote: doctorNote,
                reminderAmountMl: reminderAmountMl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HydrationSettingsTable, HydrationSettingsRow>(
                    table,
                  ),
                  $$HydrationSettingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$HydrationSettingsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$HydrationSettingsTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$HydrationSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HydrationSettingsTable,
      HydrationSettingsRow,
      $$HydrationSettingsTableFilterComposer,
      $$HydrationSettingsTableOrderingComposer,
      $$HydrationSettingsTableAnnotationComposer,
      $$HydrationSettingsTableCreateCompanionBuilder,
      $$HydrationSettingsTableUpdateCompanionBuilder,
      (HydrationSettingsRow, $$HydrationSettingsTableReferences),
      HydrationSettingsRow,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$ReminderSchedulesTableCreateCompanionBuilder =
    ReminderSchedulesCompanion Function({
      required String id,
      required String profileId,
      Value<bool> enabled,
      Value<int> startMinute,
      Value<int> endMinute,
      Value<int> intervalMinutes,
      Value<bool> repeatUntilDone,
      Value<int> repeatIntervalMinutes,
      Value<int> maxRepeatCount,
      Value<int> snoozeMinutes,
      Value<bool> quietEnabled,
      Value<int> quietStartMinute,
      Value<int> quietEndMinute,
      Value<String> weekendMode,
      Value<int> weekendStartMinute,
      Value<int> weekendEndMinute,
      Value<String> weekendDays,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ReminderSchedulesTableUpdateCompanionBuilder =
    ReminderSchedulesCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<bool> enabled,
      Value<int> startMinute,
      Value<int> endMinute,
      Value<int> intervalMinutes,
      Value<bool> repeatUntilDone,
      Value<int> repeatIntervalMinutes,
      Value<int> maxRepeatCount,
      Value<int> snoozeMinutes,
      Value<bool> quietEnabled,
      Value<int> quietStartMinute,
      Value<int> quietEndMinute,
      Value<String> weekendMode,
      Value<int> weekendStartMinute,
      Value<int> weekendEndMinute,
      Value<String> weekendDays,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ReminderSchedulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReminderSchedulesTable,
          ReminderScheduleRow
        > {
  $$ReminderSchedulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('reminder_schedules__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReminderSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderSchedulesTable> {
  $$ReminderSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalMinutes => $composableBuilder(
    column: $table.intervalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get repeatUntilDone => $composableBuilder(
    column: $table.repeatUntilDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatIntervalMinutes => $composableBuilder(
    column: $table.repeatIntervalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxRepeatCount => $composableBuilder(
    column: $table.maxRepeatCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snoozeMinutes => $composableBuilder(
    column: $table.snoozeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get quietEnabled => $composableBuilder(
    column: $table.quietEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietStartMinute => $composableBuilder(
    column: $table.quietStartMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietEndMinute => $composableBuilder(
    column: $table.quietEndMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekendMode => $composableBuilder(
    column: $table.weekendMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekendStartMinute => $composableBuilder(
    column: $table.weekendStartMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekendEndMinute => $composableBuilder(
    column: $table.weekendEndMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekendDays => $composableBuilder(
    column: $table.weekendDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderSchedulesTable> {
  $$ReminderSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalMinutes => $composableBuilder(
    column: $table.intervalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get repeatUntilDone => $composableBuilder(
    column: $table.repeatUntilDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatIntervalMinutes => $composableBuilder(
    column: $table.repeatIntervalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxRepeatCount => $composableBuilder(
    column: $table.maxRepeatCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snoozeMinutes => $composableBuilder(
    column: $table.snoozeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get quietEnabled => $composableBuilder(
    column: $table.quietEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietStartMinute => $composableBuilder(
    column: $table.quietStartMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietEndMinute => $composableBuilder(
    column: $table.quietEndMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekendMode => $composableBuilder(
    column: $table.weekendMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekendStartMinute => $composableBuilder(
    column: $table.weekendStartMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekendEndMinute => $composableBuilder(
    column: $table.weekendEndMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekendDays => $composableBuilder(
    column: $table.weekendDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderSchedulesTable> {
  $$ReminderSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endMinute =>
      $composableBuilder(column: $table.endMinute, builder: (column) => column);

  GeneratedColumn<int> get intervalMinutes => $composableBuilder(
    column: $table.intervalMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get repeatUntilDone => $composableBuilder(
    column: $table.repeatUntilDone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeatIntervalMinutes => $composableBuilder(
    column: $table.repeatIntervalMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxRepeatCount => $composableBuilder(
    column: $table.maxRepeatCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get snoozeMinutes => $composableBuilder(
    column: $table.snoozeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get quietEnabled => $composableBuilder(
    column: $table.quietEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietStartMinute => $composableBuilder(
    column: $table.quietStartMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietEndMinute => $composableBuilder(
    column: $table.quietEndMinute,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weekendMode => $composableBuilder(
    column: $table.weekendMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weekendStartMinute => $composableBuilder(
    column: $table.weekendStartMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weekendEndMinute => $composableBuilder(
    column: $table.weekendEndMinute,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weekendDays => $composableBuilder(
    column: $table.weekendDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderSchedulesTable,
          ReminderScheduleRow,
          $$ReminderSchedulesTableFilterComposer,
          $$ReminderSchedulesTableOrderingComposer,
          $$ReminderSchedulesTableAnnotationComposer,
          $$ReminderSchedulesTableCreateCompanionBuilder,
          $$ReminderSchedulesTableUpdateCompanionBuilder,
          (ReminderScheduleRow, $$ReminderSchedulesTableReferences),
          ReminderScheduleRow,
          PrefetchHooks Function({bool profileId})
        > {
  $$ReminderSchedulesTableTableManager(
    _$AppDatabase db,
    $ReminderSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderSchedulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> startMinute = const Value.absent(),
                Value<int> endMinute = const Value.absent(),
                Value<int> intervalMinutes = const Value.absent(),
                Value<bool> repeatUntilDone = const Value.absent(),
                Value<int> repeatIntervalMinutes = const Value.absent(),
                Value<int> maxRepeatCount = const Value.absent(),
                Value<int> snoozeMinutes = const Value.absent(),
                Value<bool> quietEnabled = const Value.absent(),
                Value<int> quietStartMinute = const Value.absent(),
                Value<int> quietEndMinute = const Value.absent(),
                Value<String> weekendMode = const Value.absent(),
                Value<int> weekendStartMinute = const Value.absent(),
                Value<int> weekendEndMinute = const Value.absent(),
                Value<String> weekendDays = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderSchedulesCompanion(
                id: id,
                profileId: profileId,
                enabled: enabled,
                startMinute: startMinute,
                endMinute: endMinute,
                intervalMinutes: intervalMinutes,
                repeatUntilDone: repeatUntilDone,
                repeatIntervalMinutes: repeatIntervalMinutes,
                maxRepeatCount: maxRepeatCount,
                snoozeMinutes: snoozeMinutes,
                quietEnabled: quietEnabled,
                quietStartMinute: quietStartMinute,
                quietEndMinute: quietEndMinute,
                weekendMode: weekendMode,
                weekendStartMinute: weekendStartMinute,
                weekendEndMinute: weekendEndMinute,
                weekendDays: weekendDays,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                Value<bool> enabled = const Value.absent(),
                Value<int> startMinute = const Value.absent(),
                Value<int> endMinute = const Value.absent(),
                Value<int> intervalMinutes = const Value.absent(),
                Value<bool> repeatUntilDone = const Value.absent(),
                Value<int> repeatIntervalMinutes = const Value.absent(),
                Value<int> maxRepeatCount = const Value.absent(),
                Value<int> snoozeMinutes = const Value.absent(),
                Value<bool> quietEnabled = const Value.absent(),
                Value<int> quietStartMinute = const Value.absent(),
                Value<int> quietEndMinute = const Value.absent(),
                Value<String> weekendMode = const Value.absent(),
                Value<int> weekendStartMinute = const Value.absent(),
                Value<int> weekendEndMinute = const Value.absent(),
                Value<String> weekendDays = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReminderSchedulesCompanion.insert(
                id: id,
                profileId: profileId,
                enabled: enabled,
                startMinute: startMinute,
                endMinute: endMinute,
                intervalMinutes: intervalMinutes,
                repeatUntilDone: repeatUntilDone,
                repeatIntervalMinutes: repeatIntervalMinutes,
                maxRepeatCount: maxRepeatCount,
                snoozeMinutes: snoozeMinutes,
                quietEnabled: quietEnabled,
                quietStartMinute: quietStartMinute,
                quietEndMinute: quietEndMinute,
                weekendMode: weekendMode,
                weekendStartMinute: weekendStartMinute,
                weekendEndMinute: weekendEndMinute,
                weekendDays: weekendDays,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderSchedulesTable, ReminderScheduleRow>(
                    table,
                  ),
                  $$ReminderSchedulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$ReminderSchedulesTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$ReminderSchedulesTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReminderSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderSchedulesTable,
      ReminderScheduleRow,
      $$ReminderSchedulesTableFilterComposer,
      $$ReminderSchedulesTableOrderingComposer,
      $$ReminderSchedulesTableAnnotationComposer,
      $$ReminderSchedulesTableCreateCompanionBuilder,
      $$ReminderSchedulesTableUpdateCompanionBuilder,
      (ReminderScheduleRow, $$ReminderSchedulesTableReferences),
      ReminderScheduleRow,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$ContainersTableCreateCompanionBuilder = ContainersCompanion Function({
  required String id,
  required String profileId,
  required String name,
  Value<String> kind,
  required int volumeMl,
  Value<int> sortOrder,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});
typedef $$ContainersTableUpdateCompanionBuilder = ContainersCompanion Function({
  Value<String> id,
  Value<String> profileId,
  Value<String> name,
  Value<String> kind,
  Value<int> volumeMl,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});

final class $$ContainersTableReferences
    extends BaseReferences<_$AppDatabase, $ContainersTable, ContainerRow> {
  $$ContainersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('containers__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ContainersTableFilterComposer
    extends Composer<_$AppDatabase, $ContainersTable> {
  $$ContainersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContainersTableOrderingComposer
    extends Composer<_$AppDatabase, $ContainersTable> {
  $$ContainersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContainersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContainersTable> {
  $$ContainersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get volumeMl =>
      $composableBuilder(column: $table.volumeMl, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContainersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContainersTable,
          ContainerRow,
          $$ContainersTableFilterComposer,
          $$ContainersTableOrderingComposer,
          $$ContainersTableAnnotationComposer,
          $$ContainersTableCreateCompanionBuilder,
          $$ContainersTableUpdateCompanionBuilder,
          (ContainerRow, $$ContainersTableReferences),
          ContainerRow,
          PrefetchHooks Function({bool profileId})
        > {
  $$ContainersTableTableManager(_$AppDatabase db, $ContainersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContainersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContainersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContainersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> volumeMl = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContainersCompanion(
                id: id,
                profileId: profileId,
                name: name,
                kind: kind,
                volumeMl: volumeMl,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String name,
                Value<String> kind = const Value.absent(),
                required int volumeMl,
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContainersCompanion.insert(
                id: id,
                profileId: profileId,
                name: name,
                kind: kind,
                volumeMl: volumeMl,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContainersTable, ContainerRow>(table),
                  $$ContainersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$ContainersTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$ContainersTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ContainersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContainersTable,
      ContainerRow,
      $$ContainersTableFilterComposer,
      $$ContainersTableOrderingComposer,
      $$ContainersTableAnnotationComposer,
      $$ContainersTableCreateCompanionBuilder,
      $$ContainersTableUpdateCompanionBuilder,
      (ContainerRow, $$ContainersTableReferences),
      ContainerRow,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$WaterLogsTableCreateCompanionBuilder = WaterLogsCompanion Function({
  required String id,
  required String profileId,
  required int amountMl,
  required DateTime loggedAt,
  required String localDate,
  Value<String> source,
  Value<String?> containerId,
  Value<String?> reminderEventId,
  Value<String?> note,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});
typedef $$WaterLogsTableUpdateCompanionBuilder = WaterLogsCompanion Function({
  Value<String> id,
  Value<String> profileId,
  Value<int> amountMl,
  Value<DateTime> loggedAt,
  Value<String> localDate,
  Value<String> source,
  Value<String?> containerId,
  Value<String?> reminderEventId,
  Value<String?> note,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});

final class $$WaterLogsTableReferences
    extends BaseReferences<_$AppDatabase, $WaterLogsTable, WaterLogRow> {
  $$WaterLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('water_logs__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WaterLogsTableFilterComposer
    extends Composer<_$AppDatabase, $WaterLogsTable> {
  $$WaterLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get containerId => $composableBuilder(
    column: $table.containerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderEventId => $composableBuilder(
    column: $table.reminderEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterLogsTable> {
  $$WaterLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get containerId => $composableBuilder(
    column: $table.containerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderEventId => $composableBuilder(
    column: $table.reminderEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterLogsTable> {
  $$WaterLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountMl =>
      $composableBuilder(column: $table.amountMl, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get containerId => $composableBuilder(
    column: $table.containerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderEventId => $composableBuilder(
    column: $table.reminderEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterLogsTable,
          WaterLogRow,
          $$WaterLogsTableFilterComposer,
          $$WaterLogsTableOrderingComposer,
          $$WaterLogsTableAnnotationComposer,
          $$WaterLogsTableCreateCompanionBuilder,
          $$WaterLogsTableUpdateCompanionBuilder,
          (WaterLogRow, $$WaterLogsTableReferences),
          WaterLogRow,
          PrefetchHooks Function({bool profileId})
        > {
  $$WaterLogsTableTableManager(_$AppDatabase db, $WaterLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<int> amountMl = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> containerId = const Value.absent(),
                Value<String?> reminderEventId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterLogsCompanion(
                id: id,
                profileId: profileId,
                amountMl: amountMl,
                loggedAt: loggedAt,
                localDate: localDate,
                source: source,
                containerId: containerId,
                reminderEventId: reminderEventId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required int amountMl,
                required DateTime loggedAt,
                required String localDate,
                Value<String> source = const Value.absent(),
                Value<String?> containerId = const Value.absent(),
                Value<String?> reminderEventId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterLogsCompanion.insert(
                id: id,
                profileId: profileId,
                amountMl: amountMl,
                loggedAt: loggedAt,
                localDate: localDate,
                source: source,
                containerId: containerId,
                reminderEventId: reminderEventId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WaterLogsTable, WaterLogRow>(table),
                  $$WaterLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$WaterLogsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$WaterLogsTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WaterLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterLogsTable,
      WaterLogRow,
      $$WaterLogsTableFilterComposer,
      $$WaterLogsTableOrderingComposer,
      $$WaterLogsTableAnnotationComposer,
      $$WaterLogsTableCreateCompanionBuilder,
      $$WaterLogsTableUpdateCompanionBuilder,
      (WaterLogRow, $$WaterLogsTableReferences),
      WaterLogRow,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$ReminderEventsTableCreateCompanionBuilder =
    ReminderEventsCompanion Function({
      required String id,
      required String profileId,
      required String localDate,
      required int slotMinute,
      required DateTime scheduledAt,
      Value<String> status,
      Value<DateTime?> actedAt,
      Value<int> snoozeCount,
      Value<DateTime?> snoozedUntil,
      Value<String?> waterLogId,
      Value<int?> amountMl,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ReminderEventsTableUpdateCompanionBuilder =
    ReminderEventsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDate,
      Value<int> slotMinute,
      Value<DateTime> scheduledAt,
      Value<String> status,
      Value<DateTime?> actedAt,
      Value<int> snoozeCount,
      Value<DateTime?> snoozedUntil,
      Value<String?> waterLogId,
      Value<int?> amountMl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ReminderEventsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ReminderEventsTable, ReminderEventRow> {
  $$ReminderEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('reminder_events__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReminderEventsTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderEventsTable> {
  $$ReminderEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slotMinute => $composableBuilder(
    column: $table.slotMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actedAt => $composableBuilder(
    column: $table.actedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snoozeCount => $composableBuilder(
    column: $table.snoozeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waterLogId => $composableBuilder(
    column: $table.waterLogId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderEventsTable> {
  $$ReminderEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slotMinute => $composableBuilder(
    column: $table.slotMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actedAt => $composableBuilder(
    column: $table.actedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snoozeCount => $composableBuilder(
    column: $table.snoozeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterLogId => $composableBuilder(
    column: $table.waterLogId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderEventsTable> {
  $$ReminderEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get slotMinute => $composableBuilder(
    column: $table.slotMinute,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get actedAt =>
      $composableBuilder(column: $table.actedAt, builder: (column) => column);

  GeneratedColumn<int> get snoozeCount => $composableBuilder(
    column: $table.snoozeCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get waterLogId => $composableBuilder(
    column: $table.waterLogId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMl =>
      $composableBuilder(column: $table.amountMl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReminderEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderEventsTable,
          ReminderEventRow,
          $$ReminderEventsTableFilterComposer,
          $$ReminderEventsTableOrderingComposer,
          $$ReminderEventsTableAnnotationComposer,
          $$ReminderEventsTableCreateCompanionBuilder,
          $$ReminderEventsTableUpdateCompanionBuilder,
          (ReminderEventRow, $$ReminderEventsTableReferences),
          ReminderEventRow,
          PrefetchHooks Function({bool profileId})
        > {
  $$ReminderEventsTableTableManager(
    _$AppDatabase db,
    $ReminderEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> slotMinute = const Value.absent(),
                Value<DateTime> scheduledAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> actedAt = const Value.absent(),
                Value<int> snoozeCount = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> waterLogId = const Value.absent(),
                Value<int?> amountMl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderEventsCompanion(
                id: id,
                profileId: profileId,
                localDate: localDate,
                slotMinute: slotMinute,
                scheduledAt: scheduledAt,
                status: status,
                actedAt: actedAt,
                snoozeCount: snoozeCount,
                snoozedUntil: snoozedUntil,
                waterLogId: waterLogId,
                amountMl: amountMl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDate,
                required int slotMinute,
                required DateTime scheduledAt,
                Value<String> status = const Value.absent(),
                Value<DateTime?> actedAt = const Value.absent(),
                Value<int> snoozeCount = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> waterLogId = const Value.absent(),
                Value<int?> amountMl = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReminderEventsCompanion.insert(
                id: id,
                profileId: profileId,
                localDate: localDate,
                slotMinute: slotMinute,
                scheduledAt: scheduledAt,
                status: status,
                actedAt: actedAt,
                snoozeCount: snoozeCount,
                snoozedUntil: snoozedUntil,
                waterLogId: waterLogId,
                amountMl: amountMl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderEventsTable, ReminderEventRow>(table),
                  $$ReminderEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$ReminderEventsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$ReminderEventsTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReminderEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderEventsTable,
      ReminderEventRow,
      $$ReminderEventsTableFilterComposer,
      $$ReminderEventsTableOrderingComposer,
      $$ReminderEventsTableAnnotationComposer,
      $$ReminderEventsTableCreateCompanionBuilder,
      $$ReminderEventsTableUpdateCompanionBuilder,
      (ReminderEventRow, $$ReminderEventsTableReferences),
      ReminderEventRow,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$DailySummariesTableCreateCompanionBuilder =
    DailySummariesCompanion Function({
      required String id,
      required String profileId,
      required String localDate,
      Value<int> totalMl,
      required int targetMl,
      Value<int> entryCount,
      Value<int> remindersDone,
      Value<int> remindersSkipped,
      Value<int> remindersMissed,
      Value<bool> goalMet,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DailySummariesTableUpdateCompanionBuilder =
    DailySummariesCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDate,
      Value<int> totalMl,
      Value<int> targetMl,
      Value<int> entryCount,
      Value<int> remindersDone,
      Value<int> remindersSkipped,
      Value<int> remindersMissed,
      Value<bool> goalMet,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$DailySummariesTableReferences
    extends
        BaseReferences<_$AppDatabase, $DailySummariesTable, DailySummaryRow> {
  $$DailySummariesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('daily_summaries__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DailySummariesTableFilterComposer
    extends Composer<_$AppDatabase, $DailySummariesTable> {
  $$DailySummariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMl => $composableBuilder(
    column: $table.totalMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetMl => $composableBuilder(
    column: $table.targetMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get entryCount => $composableBuilder(
    column: $table.entryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remindersDone => $composableBuilder(
    column: $table.remindersDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remindersSkipped => $composableBuilder(
    column: $table.remindersSkipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remindersMissed => $composableBuilder(
    column: $table.remindersMissed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get goalMet => $composableBuilder(
    column: $table.goalMet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailySummariesTableOrderingComposer
    extends Composer<_$AppDatabase, $DailySummariesTable> {
  $$DailySummariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMl => $composableBuilder(
    column: $table.totalMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetMl => $composableBuilder(
    column: $table.targetMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get entryCount => $composableBuilder(
    column: $table.entryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remindersDone => $composableBuilder(
    column: $table.remindersDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remindersSkipped => $composableBuilder(
    column: $table.remindersSkipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remindersMissed => $composableBuilder(
    column: $table.remindersMissed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get goalMet => $composableBuilder(
    column: $table.goalMet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailySummariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailySummariesTable> {
  $$DailySummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get totalMl =>
      $composableBuilder(column: $table.totalMl, builder: (column) => column);

  GeneratedColumn<int> get targetMl =>
      $composableBuilder(column: $table.targetMl, builder: (column) => column);

  GeneratedColumn<int> get entryCount => $composableBuilder(
    column: $table.entryCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remindersDone => $composableBuilder(
    column: $table.remindersDone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remindersSkipped => $composableBuilder(
    column: $table.remindersSkipped,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remindersMissed => $composableBuilder(
    column: $table.remindersMissed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get goalMet =>
      $composableBuilder(column: $table.goalMet, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailySummariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailySummariesTable,
          DailySummaryRow,
          $$DailySummariesTableFilterComposer,
          $$DailySummariesTableOrderingComposer,
          $$DailySummariesTableAnnotationComposer,
          $$DailySummariesTableCreateCompanionBuilder,
          $$DailySummariesTableUpdateCompanionBuilder,
          (DailySummaryRow, $$DailySummariesTableReferences),
          DailySummaryRow,
          PrefetchHooks Function({bool profileId})
        > {
  $$DailySummariesTableTableManager(
    _$AppDatabase db,
    $DailySummariesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailySummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailySummariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailySummariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> totalMl = const Value.absent(),
                Value<int> targetMl = const Value.absent(),
                Value<int> entryCount = const Value.absent(),
                Value<int> remindersDone = const Value.absent(),
                Value<int> remindersSkipped = const Value.absent(),
                Value<int> remindersMissed = const Value.absent(),
                Value<bool> goalMet = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailySummariesCompanion(
                id: id,
                profileId: profileId,
                localDate: localDate,
                totalMl: totalMl,
                targetMl: targetMl,
                entryCount: entryCount,
                remindersDone: remindersDone,
                remindersSkipped: remindersSkipped,
                remindersMissed: remindersMissed,
                goalMet: goalMet,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDate,
                Value<int> totalMl = const Value.absent(),
                required int targetMl,
                Value<int> entryCount = const Value.absent(),
                Value<int> remindersDone = const Value.absent(),
                Value<int> remindersSkipped = const Value.absent(),
                Value<int> remindersMissed = const Value.absent(),
                Value<bool> goalMet = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DailySummariesCompanion.insert(
                id: id,
                profileId: profileId,
                localDate: localDate,
                totalMl: totalMl,
                targetMl: targetMl,
                entryCount: entryCount,
                remindersDone: remindersDone,
                remindersSkipped: remindersSkipped,
                remindersMissed: remindersMissed,
                goalMet: goalMet,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailySummariesTable, DailySummaryRow>(table),
                  $$DailySummariesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$DailySummariesTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$DailySummariesTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DailySummariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailySummariesTable,
      DailySummaryRow,
      $$DailySummariesTableFilterComposer,
      $$DailySummariesTableOrderingComposer,
      $$DailySummariesTableAnnotationComposer,
      $$DailySummariesTableCreateCompanionBuilder,
      $$DailySummariesTableUpdateCompanionBuilder,
      (DailySummaryRow, $$DailySummariesTableReferences),
      DailySummaryRow,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$UserPreferencesTableCreateCompanionBuilder =
    UserPreferencesCompanion Function({
      required String id,
      required String profileId,
      Value<String> themeMode,
      Value<String> localeCode,
      Value<bool> use24h,
      Value<bool> permissionGuideSeen,
      Value<String?> lastReconciledDate,
      Value<DateTime?> lastPulledAt,
      Value<bool> shareUsageStats,
      Value<String?> installId,
      Value<String?> lastPingDate,
      Value<DateTime?> lastUpdateCheckAt,
      Value<String?> skippedUpdateVersion,
      Value<String?> alarmSoundUri,
      Value<String?> alarmSoundName,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserPreferencesTableUpdateCompanionBuilder =
    UserPreferencesCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> themeMode,
      Value<String> localeCode,
      Value<bool> use24h,
      Value<bool> permissionGuideSeen,
      Value<String?> lastReconciledDate,
      Value<DateTime?> lastPulledAt,
      Value<bool> shareUsageStats,
      Value<String?> installId,
      Value<String?> lastPingDate,
      Value<DateTime?> lastUpdateCheckAt,
      Value<String?> skippedUpdateVersion,
      Value<String?> alarmSoundUri,
      Value<String?> alarmSoundName,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$UserPreferencesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $UserPreferencesTable,
          UserPreferencesRow
        > {
  $$UserPreferencesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('user_preferences__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get use24h => $composableBuilder(
    column: $table.use24h,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get permissionGuideSeen => $composableBuilder(
    column: $table.permissionGuideSeen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastReconciledDate => $composableBuilder(
    column: $table.lastReconciledDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shareUsageStats => $composableBuilder(
    column: $table.shareUsageStats,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get installId => $composableBuilder(
    column: $table.installId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastPingDate => $composableBuilder(
    column: $table.lastPingDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdateCheckAt => $composableBuilder(
    column: $table.lastUpdateCheckAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skippedUpdateVersion => $composableBuilder(
    column: $table.skippedUpdateVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alarmSoundUri => $composableBuilder(
    column: $table.alarmSoundUri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alarmSoundName => $composableBuilder(
    column: $table.alarmSoundName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get use24h => $composableBuilder(
    column: $table.use24h,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get permissionGuideSeen => $composableBuilder(
    column: $table.permissionGuideSeen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastReconciledDate => $composableBuilder(
    column: $table.lastReconciledDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shareUsageStats => $composableBuilder(
    column: $table.shareUsageStats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get installId => $composableBuilder(
    column: $table.installId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastPingDate => $composableBuilder(
    column: $table.lastPingDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdateCheckAt => $composableBuilder(
    column: $table.lastUpdateCheckAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skippedUpdateVersion => $composableBuilder(
    column: $table.skippedUpdateVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alarmSoundUri => $composableBuilder(
    column: $table.alarmSoundUri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alarmSoundName => $composableBuilder(
    column: $table.alarmSoundName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get use24h =>
      $composableBuilder(column: $table.use24h, builder: (column) => column);

  GeneratedColumn<bool> get permissionGuideSeen => $composableBuilder(
    column: $table.permissionGuideSeen,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastReconciledDate => $composableBuilder(
    column: $table.lastReconciledDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shareUsageStats => $composableBuilder(
    column: $table.shareUsageStats,
    builder: (column) => column,
  );

  GeneratedColumn<String> get installId =>
      $composableBuilder(column: $table.installId, builder: (column) => column);

  GeneratedColumn<String> get lastPingDate => $composableBuilder(
    column: $table.lastPingDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastUpdateCheckAt => $composableBuilder(
    column: $table.lastUpdateCheckAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skippedUpdateVersion => $composableBuilder(
    column: $table.skippedUpdateVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alarmSoundUri => $composableBuilder(
    column: $table.alarmSoundUri,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alarmSoundName => $composableBuilder(
    column: $table.alarmSoundName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserPreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserPreferencesTable,
          UserPreferencesRow,
          $$UserPreferencesTableFilterComposer,
          $$UserPreferencesTableOrderingComposer,
          $$UserPreferencesTableAnnotationComposer,
          $$UserPreferencesTableCreateCompanionBuilder,
          $$UserPreferencesTableUpdateCompanionBuilder,
          (UserPreferencesRow, $$UserPreferencesTableReferences),
          UserPreferencesRow,
          PrefetchHooks Function({bool profileId})
        > {
  $$UserPreferencesTableTableManager(
    _$AppDatabase db,
    $UserPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> localeCode = const Value.absent(),
                Value<bool> use24h = const Value.absent(),
                Value<bool> permissionGuideSeen = const Value.absent(),
                Value<String?> lastReconciledDate = const Value.absent(),
                Value<DateTime?> lastPulledAt = const Value.absent(),
                Value<bool> shareUsageStats = const Value.absent(),
                Value<String?> installId = const Value.absent(),
                Value<String?> lastPingDate = const Value.absent(),
                Value<DateTime?> lastUpdateCheckAt = const Value.absent(),
                Value<String?> skippedUpdateVersion = const Value.absent(),
                Value<String?> alarmSoundUri = const Value.absent(),
                Value<String?> alarmSoundName = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserPreferencesCompanion(
                id: id,
                profileId: profileId,
                themeMode: themeMode,
                localeCode: localeCode,
                use24h: use24h,
                permissionGuideSeen: permissionGuideSeen,
                lastReconciledDate: lastReconciledDate,
                lastPulledAt: lastPulledAt,
                shareUsageStats: shareUsageStats,
                installId: installId,
                lastPingDate: lastPingDate,
                lastUpdateCheckAt: lastUpdateCheckAt,
                skippedUpdateVersion: skippedUpdateVersion,
                alarmSoundUri: alarmSoundUri,
                alarmSoundName: alarmSoundName,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                Value<String> themeMode = const Value.absent(),
                Value<String> localeCode = const Value.absent(),
                Value<bool> use24h = const Value.absent(),
                Value<bool> permissionGuideSeen = const Value.absent(),
                Value<String?> lastReconciledDate = const Value.absent(),
                Value<DateTime?> lastPulledAt = const Value.absent(),
                Value<bool> shareUsageStats = const Value.absent(),
                Value<String?> installId = const Value.absent(),
                Value<String?> lastPingDate = const Value.absent(),
                Value<DateTime?> lastUpdateCheckAt = const Value.absent(),
                Value<String?> skippedUpdateVersion = const Value.absent(),
                Value<String?> alarmSoundUri = const Value.absent(),
                Value<String?> alarmSoundName = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserPreferencesCompanion.insert(
                id: id,
                profileId: profileId,
                themeMode: themeMode,
                localeCode: localeCode,
                use24h: use24h,
                permissionGuideSeen: permissionGuideSeen,
                lastReconciledDate: lastReconciledDate,
                lastPulledAt: lastPulledAt,
                shareUsageStats: shareUsageStats,
                installId: installId,
                lastPingDate: lastPingDate,
                lastUpdateCheckAt: lastUpdateCheckAt,
                skippedUpdateVersion: skippedUpdateVersion,
                alarmSoundUri: alarmSoundUri,
                alarmSoundName: alarmSoundName,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserPreferencesTable, UserPreferencesRow>(table),
                  $$UserPreferencesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$UserPreferencesTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$UserPreferencesTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$UserPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserPreferencesTable,
      UserPreferencesRow,
      $$UserPreferencesTableFilterComposer,
      $$UserPreferencesTableOrderingComposer,
      $$UserPreferencesTableAnnotationComposer,
      $$UserPreferencesTableCreateCompanionBuilder,
      $$UserPreferencesTableUpdateCompanionBuilder,
      (UserPreferencesRow, $$UserPreferencesTableReferences),
      UserPreferencesRow,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$SyncQueueTableCreateCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  required String entityTable,
  required String rowId,
  required DateTime queuedAt,
  Value<int> attempts,
  Value<String?> lastError,
});
typedef $$SyncQueueTableUpdateCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  Value<String> entityTable,
  Value<String> rowId,
  Value<DateTime> queuedAt,
  Value<int> attempts,
  Value<String?> lastError,
});

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityTable => $composableBuilder(
    column: $table.entityTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityTable => $composableBuilder(
    column: $table.entityTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityTable => $composableBuilder(
    column: $table.entityTable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueRow,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueRow,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueRow>,
          ),
          SyncQueueRow,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entityTable = const Value.absent(),
                Value<String> rowId = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                entityTable: entityTable,
                rowId: rowId,
                queuedAt: queuedAt,
                attempts: attempts,
                lastError: lastError,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entityTable,
                required String rowId,
                required DateTime queuedAt,
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => SyncQueueCompanion.insert(
                id: id,
                entityTable: entityTable,
                rowId: rowId,
                queuedAt: queuedAt,
                attempts: attempts,
                lastError: lastError,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTable, SyncQueueRow>(table),
                  BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueRow,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueRow,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueRow>,
      ),
      SyncQueueRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$HydrationSettingsTableTableManager get hydrationSettings =>
      $$HydrationSettingsTableTableManager(_db, _db.hydrationSettings);
  $$ReminderSchedulesTableTableManager get reminderSchedules =>
      $$ReminderSchedulesTableTableManager(_db, _db.reminderSchedules);
  $$ContainersTableTableManager get containers =>
      $$ContainersTableTableManager(_db, _db.containers);
  $$WaterLogsTableTableManager get waterLogs =>
      $$WaterLogsTableTableManager(_db, _db.waterLogs);
  $$ReminderEventsTableTableManager get reminderEvents =>
      $$ReminderEventsTableTableManager(_db, _db.reminderEvents);
  $$DailySummariesTableTableManager get dailySummaries =>
      $$DailySummariesTableTableManager(_db, _db.dailySummaries);
  $$UserPreferencesTableTableManager get userPreferences =>
      $$UserPreferencesTableTableManager(_db, _db.userPreferences);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
}
