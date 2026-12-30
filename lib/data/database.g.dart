// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<ProfileKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ProfileKind>($ProfilesTable.$converterkind);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Tracking, String> tracking =
      GeneratedColumn<String>(
        'tracking',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Tracking>($ProfilesTable.$convertertracking);
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<int> goal = GeneratedColumn<int>(
    'goal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weeklyOffMeta = const VerificationMeta(
    'weeklyOff',
  );
  @override
  late final GeneratedColumn<int> weeklyOff = GeneratedColumn<int>(
    'weekly_off',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _accentMeta = const VerificationMeta('accent');
  @override
  late final GeneratedColumn<int> accent = GeneratedColumn<int>(
    'accent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysPerWeekMeta = const VerificationMeta(
    'daysPerWeek',
  );
  @override
  late final GeneratedColumn<int> daysPerWeek = GeneratedColumn<int>(
    'days_per_week',
    aliasedName,
    false,
    check: () => ComparableExpr(daysPerWeek).isBetweenValues(1, 7),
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
  static const VerificationMeta _attendanceTargetMeta = const VerificationMeta(
    'attendanceTarget',
  );
  @override
  late final GeneratedColumn<int> attendanceTarget = GeneratedColumn<int>(
    'attendance_target',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderAtMeta = const VerificationMeta(
    'reminderAt',
  );
  @override
  late final GeneratedColumn<int> reminderAt = GeneratedColumn<int>(
    'reminder_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderDaysMeta = const VerificationMeta(
    'reminderDays',
  );
  @override
  late final GeneratedColumn<int> reminderDays = GeneratedColumn<int>(
    'reminder_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(127),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    name,
    tracking,
    emoji,
    goal,
    weeklyOff,
    accent,
    daysPerWeek,
    sortOrder,
    attendanceTarget,
    reminderAt,
    reminderDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['icon_name']!, _emojiMeta),
      );
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    }
    if (data.containsKey('weekly_off')) {
      context.handle(
        _weeklyOffMeta,
        weeklyOff.isAcceptableOrUnknown(data['weekly_off']!, _weeklyOffMeta),
      );
    }
    if (data.containsKey('accent')) {
      context.handle(
        _accentMeta,
        accent.isAcceptableOrUnknown(data['accent']!, _accentMeta),
      );
    } else if (isInserting) {
      context.missing(_accentMeta);
    }
    if (data.containsKey('days_per_week')) {
      context.handle(
        _daysPerWeekMeta,
        daysPerWeek.isAcceptableOrUnknown(
          data['days_per_week']!,
          _daysPerWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_daysPerWeekMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('attendance_target')) {
      context.handle(
        _attendanceTargetMeta,
        attendanceTarget.isAcceptableOrUnknown(
          data['attendance_target']!,
          _attendanceTargetMeta,
        ),
      );
    }
    if (data.containsKey('reminder_at')) {
      context.handle(
        _reminderAtMeta,
        reminderAt.isAcceptableOrUnknown(data['reminder_at']!, _reminderAtMeta),
      );
    }
    if (data.containsKey('reminder_days')) {
      context.handle(
        _reminderDaysMeta,
        reminderDays.isAcceptableOrUnknown(
          data['reminder_days']!,
          _reminderDaysMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: $ProfilesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      tracking: $ProfilesTable.$convertertracking.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tracking'],
        )!,
      ),
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      ),
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal'],
      ),
      weeklyOff: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_off'],
      )!,
      accent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accent'],
      )!,
      daysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_per_week'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      attendanceTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attendance_target'],
      ),
      reminderAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_at'],
      ),
      reminderDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_days'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ProfileKind, String, String> $converterkind =
      const EnumNameConverter<ProfileKind>(ProfileKind.values);
  static JsonTypeConverter2<Tracking, String, String> $convertertracking =
      const EnumNameConverter<Tracking>(Tracking.values);
}

class Profile extends DataClass implements Insertable<Profile> {
  final int id;
  final ProfileKind kind;

  /// Null for predefined profiles, whose names come from the translation files.
  final String? name;
  final Tracking tracking;

  /// Null uses the profile kind's own emoji.
  final String? emoji;

  /// Daily goal in the tracking type's own unit: steps, minutes or count.
  final int? goal;
  final int weeklyOff;
  final int accent;
  final int daysPerWeek;
  final int sortOrder;

  /// Office only: the monthly attendance percentage to stay above.
  final int? attendanceTarget;

  /// Minutes after midnight, or null for no reminder.
  final int? reminderAt;
  final int reminderDays;
  const Profile({
    required this.id,
    required this.kind,
    this.name,
    required this.tracking,
    this.emoji,
    this.goal,
    required this.weeklyOff,
    required this.accent,
    required this.daysPerWeek,
    required this.sortOrder,
    this.attendanceTarget,
    this.reminderAt,
    required this.reminderDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['kind'] = Variable<String>($ProfilesTable.$converterkind.toSql(kind));
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    {
      map['tracking'] = Variable<String>(
        $ProfilesTable.$convertertracking.toSql(tracking),
      );
    }
    if (!nullToAbsent || emoji != null) {
      map['icon_name'] = Variable<String>(emoji);
    }
    if (!nullToAbsent || goal != null) {
      map['goal'] = Variable<int>(goal);
    }
    map['weekly_off'] = Variable<int>(weeklyOff);
    map['accent'] = Variable<int>(accent);
    map['days_per_week'] = Variable<int>(daysPerWeek);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || attendanceTarget != null) {
      map['attendance_target'] = Variable<int>(attendanceTarget);
    }
    if (!nullToAbsent || reminderAt != null) {
      map['reminder_at'] = Variable<int>(reminderAt);
    }
    map['reminder_days'] = Variable<int>(reminderDays);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      kind: Value(kind),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      tracking: Value(tracking),
      emoji: emoji == null && nullToAbsent
          ? const Value.absent()
          : Value(emoji),
      goal: goal == null && nullToAbsent ? const Value.absent() : Value(goal),
      weeklyOff: Value(weeklyOff),
      accent: Value(accent),
      daysPerWeek: Value(daysPerWeek),
      sortOrder: Value(sortOrder),
      attendanceTarget: attendanceTarget == null && nullToAbsent
          ? const Value.absent()
          : Value(attendanceTarget),
      reminderAt: reminderAt == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderAt),
      reminderDays: Value(reminderDays),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<int>(json['id']),
      kind: $ProfilesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      name: serializer.fromJson<String?>(json['name']),
      tracking: $ProfilesTable.$convertertracking.fromJson(
        serializer.fromJson<String>(json['tracking']),
      ),
      emoji: serializer.fromJson<String?>(json['emoji']),
      goal: serializer.fromJson<int?>(json['goal']),
      weeklyOff: serializer.fromJson<int>(json['weeklyOff']),
      accent: serializer.fromJson<int>(json['accent']),
      daysPerWeek: serializer.fromJson<int>(json['daysPerWeek']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      attendanceTarget: serializer.fromJson<int?>(json['attendanceTarget']),
      reminderAt: serializer.fromJson<int?>(json['reminderAt']),
      reminderDays: serializer.fromJson<int>(json['reminderDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(
        $ProfilesTable.$converterkind.toJson(kind),
      ),
      'name': serializer.toJson<String?>(name),
      'tracking': serializer.toJson<String>(
        $ProfilesTable.$convertertracking.toJson(tracking),
      ),
      'emoji': serializer.toJson<String?>(emoji),
      'goal': serializer.toJson<int?>(goal),
      'weeklyOff': serializer.toJson<int>(weeklyOff),
      'accent': serializer.toJson<int>(accent),
      'daysPerWeek': serializer.toJson<int>(daysPerWeek),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'attendanceTarget': serializer.toJson<int?>(attendanceTarget),
      'reminderAt': serializer.toJson<int?>(reminderAt),
      'reminderDays': serializer.toJson<int>(reminderDays),
    };
  }

  Profile copyWith({
    int? id,
    ProfileKind? kind,
    Value<String?> name = const Value.absent(),
    Tracking? tracking,
    Value<String?> emoji = const Value.absent(),
    Value<int?> goal = const Value.absent(),
    int? weeklyOff,
    int? accent,
    int? daysPerWeek,
    int? sortOrder,
    Value<int?> attendanceTarget = const Value.absent(),
    Value<int?> reminderAt = const Value.absent(),
    int? reminderDays,
  }) => Profile(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    name: name.present ? name.value : this.name,
    tracking: tracking ?? this.tracking,
    emoji: emoji.present ? emoji.value : this.emoji,
    goal: goal.present ? goal.value : this.goal,
    weeklyOff: weeklyOff ?? this.weeklyOff,
    accent: accent ?? this.accent,
    daysPerWeek: daysPerWeek ?? this.daysPerWeek,
    sortOrder: sortOrder ?? this.sortOrder,
    attendanceTarget: attendanceTarget.present
        ? attendanceTarget.value
        : this.attendanceTarget,
    reminderAt: reminderAt.present ? reminderAt.value : this.reminderAt,
    reminderDays: reminderDays ?? this.reminderDays,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      name: data.name.present ? data.name.value : this.name,
      tracking: data.tracking.present ? data.tracking.value : this.tracking,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      goal: data.goal.present ? data.goal.value : this.goal,
      weeklyOff: data.weeklyOff.present ? data.weeklyOff.value : this.weeklyOff,
      accent: data.accent.present ? data.accent.value : this.accent,
      daysPerWeek: data.daysPerWeek.present
          ? data.daysPerWeek.value
          : this.daysPerWeek,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      attendanceTarget: data.attendanceTarget.present
          ? data.attendanceTarget.value
          : this.attendanceTarget,
      reminderAt: data.reminderAt.present
          ? data.reminderAt.value
          : this.reminderAt,
      reminderDays: data.reminderDays.present
          ? data.reminderDays.value
          : this.reminderDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('name: $name, ')
          ..write('tracking: $tracking, ')
          ..write('emoji: $emoji, ')
          ..write('goal: $goal, ')
          ..write('weeklyOff: $weeklyOff, ')
          ..write('accent: $accent, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('attendanceTarget: $attendanceTarget, ')
          ..write('reminderAt: $reminderAt, ')
          ..write('reminderDays: $reminderDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    name,
    tracking,
    emoji,
    goal,
    weeklyOff,
    accent,
    daysPerWeek,
    sortOrder,
    attendanceTarget,
    reminderAt,
    reminderDays,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.name == this.name &&
          other.tracking == this.tracking &&
          other.emoji == this.emoji &&
          other.goal == this.goal &&
          other.weeklyOff == this.weeklyOff &&
          other.accent == this.accent &&
          other.daysPerWeek == this.daysPerWeek &&
          other.sortOrder == this.sortOrder &&
          other.attendanceTarget == this.attendanceTarget &&
          other.reminderAt == this.reminderAt &&
          other.reminderDays == this.reminderDays);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<int> id;
  final Value<ProfileKind> kind;
  final Value<String?> name;
  final Value<Tracking> tracking;
  final Value<String?> emoji;
  final Value<int?> goal;
  final Value<int> weeklyOff;
  final Value<int> accent;
  final Value<int> daysPerWeek;
  final Value<int> sortOrder;
  final Value<int?> attendanceTarget;
  final Value<int?> reminderAt;
  final Value<int> reminderDays;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.name = const Value.absent(),
    this.tracking = const Value.absent(),
    this.emoji = const Value.absent(),
    this.goal = const Value.absent(),
    this.weeklyOff = const Value.absent(),
    this.accent = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.attendanceTarget = const Value.absent(),
    this.reminderAt = const Value.absent(),
    this.reminderDays = const Value.absent(),
  });
  ProfilesCompanion.insert({
    this.id = const Value.absent(),
    required ProfileKind kind,
    this.name = const Value.absent(),
    required Tracking tracking,
    this.emoji = const Value.absent(),
    this.goal = const Value.absent(),
    this.weeklyOff = const Value.absent(),
    required int accent,
    required int daysPerWeek,
    this.sortOrder = const Value.absent(),
    this.attendanceTarget = const Value.absent(),
    this.reminderAt = const Value.absent(),
    this.reminderDays = const Value.absent(),
  }) : kind = Value(kind),
       tracking = Value(tracking),
       accent = Value(accent),
       daysPerWeek = Value(daysPerWeek);
  static Insertable<Profile> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? name,
    Expression<String>? tracking,
    Expression<String>? emoji,
    Expression<int>? goal,
    Expression<int>? weeklyOff,
    Expression<int>? accent,
    Expression<int>? daysPerWeek,
    Expression<int>? sortOrder,
    Expression<int>? attendanceTarget,
    Expression<int>? reminderAt,
    Expression<int>? reminderDays,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (name != null) 'name': name,
      if (tracking != null) 'tracking': tracking,
      if (emoji != null) 'icon_name': emoji,
      if (goal != null) 'goal': goal,
      if (weeklyOff != null) 'weekly_off': weeklyOff,
      if (accent != null) 'accent': accent,
      if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (attendanceTarget != null) 'attendance_target': attendanceTarget,
      if (reminderAt != null) 'reminder_at': reminderAt,
      if (reminderDays != null) 'reminder_days': reminderDays,
    });
  }

  ProfilesCompanion copyWith({
    Value<int>? id,
    Value<ProfileKind>? kind,
    Value<String?>? name,
    Value<Tracking>? tracking,
    Value<String?>? emoji,
    Value<int?>? goal,
    Value<int>? weeklyOff,
    Value<int>? accent,
    Value<int>? daysPerWeek,
    Value<int>? sortOrder,
    Value<int?>? attendanceTarget,
    Value<int?>? reminderAt,
    Value<int>? reminderDays,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      name: name ?? this.name,
      tracking: tracking ?? this.tracking,
      emoji: emoji ?? this.emoji,
      goal: goal ?? this.goal,
      weeklyOff: weeklyOff ?? this.weeklyOff,
      accent: accent ?? this.accent,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      sortOrder: sortOrder ?? this.sortOrder,
      attendanceTarget: attendanceTarget ?? this.attendanceTarget,
      reminderAt: reminderAt ?? this.reminderAt,
      reminderDays: reminderDays ?? this.reminderDays,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $ProfilesTable.$converterkind.toSql(kind.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (tracking.present) {
      map['tracking'] = Variable<String>(
        $ProfilesTable.$convertertracking.toSql(tracking.value),
      );
    }
    if (emoji.present) {
      map['icon_name'] = Variable<String>(emoji.value);
    }
    if (goal.present) {
      map['goal'] = Variable<int>(goal.value);
    }
    if (weeklyOff.present) {
      map['weekly_off'] = Variable<int>(weeklyOff.value);
    }
    if (accent.present) {
      map['accent'] = Variable<int>(accent.value);
    }
    if (daysPerWeek.present) {
      map['days_per_week'] = Variable<int>(daysPerWeek.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (attendanceTarget.present) {
      map['attendance_target'] = Variable<int>(attendanceTarget.value);
    }
    if (reminderAt.present) {
      map['reminder_at'] = Variable<int>(reminderAt.value);
    }
    if (reminderDays.present) {
      map['reminder_days'] = Variable<int>(reminderDays.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('name: $name, ')
          ..write('tracking: $tracking, ')
          ..write('emoji: $emoji, ')
          ..write('goal: $goal, ')
          ..write('weeklyOff: $weeklyOff, ')
          ..write('accent: $accent, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('attendanceTarget: $attendanceTarget, ')
          ..write('reminderAt: $reminderAt, ')
          ..write('reminderDays: $reminderDays')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedAtMeta = const VerificationMeta(
    'pausedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pausedAt = GeneratedColumn<DateTime>(
    'paused_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedSecondsMeta = const VerificationMeta(
    'pausedSeconds',
  );
  @override
  late final GeneratedColumn<int> pausedSeconds = GeneratedColumn<int>(
    'paused_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<int> count = GeneratedColumn<int>(
    'count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Sport?, String> sport =
      GeneratedColumn<String>(
        'sport',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Sport?>($SessionsTable.$convertersportn);
  @override
  late final GeneratedColumnWithTypeConverter<MatchResult?, String> result =
      GeneratedColumn<String>(
        'result',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<MatchResult?>($SessionsTable.$converterresultn);
  static const VerificationMeta _ourScoreMeta = const VerificationMeta(
    'ourScore',
  );
  @override
  late final GeneratedColumn<int> ourScore = GeneratedColumn<int>(
    'our_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _theirScoreMeta = const VerificationMeta(
    'theirScore',
  );
  @override
  late final GeneratedColumn<int> theirScore = GeneratedColumn<int>(
    'their_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metresMeta = const VerificationMeta('metres');
  @override
  late final GeneratedColumn<double> metres = GeneratedColumn<double>(
    'metres',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metresEstimatedMeta = const VerificationMeta(
    'metresEstimated',
  );
  @override
  late final GeneratedColumn<bool> metresEstimated = GeneratedColumn<bool>(
    'metres_estimated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("metres_estimated" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _bestKmSecondsMeta = const VerificationMeta(
    'bestKmSeconds',
  );
  @override
  late final GeneratedColumn<int> bestKmSeconds = GeneratedColumn<int>(
    'best_km_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _best5kSecondsMeta = const VerificationMeta(
    'best5kSeconds',
  );
  @override
  late final GeneratedColumn<int> best5kSeconds = GeneratedColumn<int>(
    'best5k_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    startedAt,
    endedAt,
    pausedAt,
    pausedSeconds,
    count,
    sport,
    result,
    ourScore,
    theirScore,
    steps,
    metres,
    metresEstimated,
    bestKmSeconds,
    best5kSeconds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('paused_at')) {
      context.handle(
        _pausedAtMeta,
        pausedAt.isAcceptableOrUnknown(data['paused_at']!, _pausedAtMeta),
      );
    }
    if (data.containsKey('paused_seconds')) {
      context.handle(
        _pausedSecondsMeta,
        pausedSeconds.isAcceptableOrUnknown(
          data['paused_seconds']!,
          _pausedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
    }
    if (data.containsKey('our_score')) {
      context.handle(
        _ourScoreMeta,
        ourScore.isAcceptableOrUnknown(data['our_score']!, _ourScoreMeta),
      );
    }
    if (data.containsKey('their_score')) {
      context.handle(
        _theirScoreMeta,
        theirScore.isAcceptableOrUnknown(data['their_score']!, _theirScoreMeta),
      );
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    if (data.containsKey('metres')) {
      context.handle(
        _metresMeta,
        metres.isAcceptableOrUnknown(data['metres']!, _metresMeta),
      );
    }
    if (data.containsKey('metres_estimated')) {
      context.handle(
        _metresEstimatedMeta,
        metresEstimated.isAcceptableOrUnknown(
          data['metres_estimated']!,
          _metresEstimatedMeta,
        ),
      );
    }
    if (data.containsKey('best_km_seconds')) {
      context.handle(
        _bestKmSecondsMeta,
        bestKmSeconds.isAcceptableOrUnknown(
          data['best_km_seconds']!,
          _bestKmSecondsMeta,
        ),
      );
    }
    if (data.containsKey('best5k_seconds')) {
      context.handle(
        _best5kSecondsMeta,
        best5kSeconds.isAcceptableOrUnknown(
          data['best5k_seconds']!,
          _best5kSecondsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      pausedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paused_at'],
      ),
      pausedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paused_seconds'],
      )!,
      count: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}count'],
      ),
      sport: $SessionsTable.$convertersportn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sport'],
        ),
      ),
      result: $SessionsTable.$converterresultn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}result'],
        ),
      ),
      ourScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}our_score'],
      ),
      theirScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}their_score'],
      ),
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      ),
      metres: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}metres'],
      ),
      metresEstimated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}metres_estimated'],
      )!,
      bestKmSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}best_km_seconds'],
      ),
      best5kSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}best5k_seconds'],
      ),
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Sport, String, String> $convertersport =
      const EnumNameConverter<Sport>(Sport.values);
  static JsonTypeConverter2<Sport?, String?, String?> $convertersportn =
      JsonTypeConverter2.asNullable($convertersport);
  static JsonTypeConverter2<MatchResult, String, String> $converterresult =
      const EnumNameConverter<MatchResult>(MatchResult.values);
  static JsonTypeConverter2<MatchResult?, String?, String?> $converterresultn =
      JsonTypeConverter2.asNullable($converterresult);
}

class Session extends DataClass implements Insertable<Session> {
  final int id;
  final int profileId;
  final DateTime startedAt;
  final DateTime? endedAt;
  final DateTime? pausedAt;
  final int pausedSeconds;
  final int? count;
  final Sport? sport;
  final MatchResult? result;
  final int? ourScore;
  final int? theirScore;
  final int? steps;
  final double? metres;

  /// True when [metres] came from steps because there was no usable GPS.
  final bool metresEstimated;

  /// Fastest stretch of 1 km and 5 km inside the session, from GPS only.
  final int? bestKmSeconds;
  final int? best5kSeconds;
  const Session({
    required this.id,
    required this.profileId,
    required this.startedAt,
    this.endedAt,
    this.pausedAt,
    required this.pausedSeconds,
    this.count,
    this.sport,
    this.result,
    this.ourScore,
    this.theirScore,
    this.steps,
    this.metres,
    required this.metresEstimated,
    this.bestKmSeconds,
    this.best5kSeconds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || pausedAt != null) {
      map['paused_at'] = Variable<DateTime>(pausedAt);
    }
    map['paused_seconds'] = Variable<int>(pausedSeconds);
    if (!nullToAbsent || count != null) {
      map['count'] = Variable<int>(count);
    }
    if (!nullToAbsent || sport != null) {
      map['sport'] = Variable<String>(
        $SessionsTable.$convertersportn.toSql(sport),
      );
    }
    if (!nullToAbsent || result != null) {
      map['result'] = Variable<String>(
        $SessionsTable.$converterresultn.toSql(result),
      );
    }
    if (!nullToAbsent || ourScore != null) {
      map['our_score'] = Variable<int>(ourScore);
    }
    if (!nullToAbsent || theirScore != null) {
      map['their_score'] = Variable<int>(theirScore);
    }
    if (!nullToAbsent || steps != null) {
      map['steps'] = Variable<int>(steps);
    }
    if (!nullToAbsent || metres != null) {
      map['metres'] = Variable<double>(metres);
    }
    map['metres_estimated'] = Variable<bool>(metresEstimated);
    if (!nullToAbsent || bestKmSeconds != null) {
      map['best_km_seconds'] = Variable<int>(bestKmSeconds);
    }
    if (!nullToAbsent || best5kSeconds != null) {
      map['best5k_seconds'] = Variable<int>(best5kSeconds);
    }
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      pausedAt: pausedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedAt),
      pausedSeconds: Value(pausedSeconds),
      count: count == null && nullToAbsent
          ? const Value.absent()
          : Value(count),
      sport: sport == null && nullToAbsent
          ? const Value.absent()
          : Value(sport),
      result: result == null && nullToAbsent
          ? const Value.absent()
          : Value(result),
      ourScore: ourScore == null && nullToAbsent
          ? const Value.absent()
          : Value(ourScore),
      theirScore: theirScore == null && nullToAbsent
          ? const Value.absent()
          : Value(theirScore),
      steps: steps == null && nullToAbsent
          ? const Value.absent()
          : Value(steps),
      metres: metres == null && nullToAbsent
          ? const Value.absent()
          : Value(metres),
      metresEstimated: Value(metresEstimated),
      bestKmSeconds: bestKmSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(bestKmSeconds),
      best5kSeconds: best5kSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(best5kSeconds),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      pausedAt: serializer.fromJson<DateTime?>(json['pausedAt']),
      pausedSeconds: serializer.fromJson<int>(json['pausedSeconds']),
      count: serializer.fromJson<int?>(json['count']),
      sport: $SessionsTable.$convertersportn.fromJson(
        serializer.fromJson<String?>(json['sport']),
      ),
      result: $SessionsTable.$converterresultn.fromJson(
        serializer.fromJson<String?>(json['result']),
      ),
      ourScore: serializer.fromJson<int?>(json['ourScore']),
      theirScore: serializer.fromJson<int?>(json['theirScore']),
      steps: serializer.fromJson<int?>(json['steps']),
      metres: serializer.fromJson<double?>(json['metres']),
      metresEstimated: serializer.fromJson<bool>(json['metresEstimated']),
      bestKmSeconds: serializer.fromJson<int?>(json['bestKmSeconds']),
      best5kSeconds: serializer.fromJson<int?>(json['best5kSeconds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'pausedAt': serializer.toJson<DateTime?>(pausedAt),
      'pausedSeconds': serializer.toJson<int>(pausedSeconds),
      'count': serializer.toJson<int?>(count),
      'sport': serializer.toJson<String?>(
        $SessionsTable.$convertersportn.toJson(sport),
      ),
      'result': serializer.toJson<String?>(
        $SessionsTable.$converterresultn.toJson(result),
      ),
      'ourScore': serializer.toJson<int?>(ourScore),
      'theirScore': serializer.toJson<int?>(theirScore),
      'steps': serializer.toJson<int?>(steps),
      'metres': serializer.toJson<double?>(metres),
      'metresEstimated': serializer.toJson<bool>(metresEstimated),
      'bestKmSeconds': serializer.toJson<int?>(bestKmSeconds),
      'best5kSeconds': serializer.toJson<int?>(best5kSeconds),
    };
  }

  Session copyWith({
    int? id,
    int? profileId,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<DateTime?> pausedAt = const Value.absent(),
    int? pausedSeconds,
    Value<int?> count = const Value.absent(),
    Value<Sport?> sport = const Value.absent(),
    Value<MatchResult?> result = const Value.absent(),
    Value<int?> ourScore = const Value.absent(),
    Value<int?> theirScore = const Value.absent(),
    Value<int?> steps = const Value.absent(),
    Value<double?> metres = const Value.absent(),
    bool? metresEstimated,
    Value<int?> bestKmSeconds = const Value.absent(),
    Value<int?> best5kSeconds = const Value.absent(),
  }) => Session(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    pausedAt: pausedAt.present ? pausedAt.value : this.pausedAt,
    pausedSeconds: pausedSeconds ?? this.pausedSeconds,
    count: count.present ? count.value : this.count,
    sport: sport.present ? sport.value : this.sport,
    result: result.present ? result.value : this.result,
    ourScore: ourScore.present ? ourScore.value : this.ourScore,
    theirScore: theirScore.present ? theirScore.value : this.theirScore,
    steps: steps.present ? steps.value : this.steps,
    metres: metres.present ? metres.value : this.metres,
    metresEstimated: metresEstimated ?? this.metresEstimated,
    bestKmSeconds: bestKmSeconds.present
        ? bestKmSeconds.value
        : this.bestKmSeconds,
    best5kSeconds: best5kSeconds.present
        ? best5kSeconds.value
        : this.best5kSeconds,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      pausedAt: data.pausedAt.present ? data.pausedAt.value : this.pausedAt,
      pausedSeconds: data.pausedSeconds.present
          ? data.pausedSeconds.value
          : this.pausedSeconds,
      count: data.count.present ? data.count.value : this.count,
      sport: data.sport.present ? data.sport.value : this.sport,
      result: data.result.present ? data.result.value : this.result,
      ourScore: data.ourScore.present ? data.ourScore.value : this.ourScore,
      theirScore: data.theirScore.present
          ? data.theirScore.value
          : this.theirScore,
      steps: data.steps.present ? data.steps.value : this.steps,
      metres: data.metres.present ? data.metres.value : this.metres,
      metresEstimated: data.metresEstimated.present
          ? data.metresEstimated.value
          : this.metresEstimated,
      bestKmSeconds: data.bestKmSeconds.present
          ? data.bestKmSeconds.value
          : this.bestKmSeconds,
      best5kSeconds: data.best5kSeconds.present
          ? data.best5kSeconds.value
          : this.best5kSeconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedSeconds: $pausedSeconds, ')
          ..write('count: $count, ')
          ..write('sport: $sport, ')
          ..write('result: $result, ')
          ..write('ourScore: $ourScore, ')
          ..write('theirScore: $theirScore, ')
          ..write('steps: $steps, ')
          ..write('metres: $metres, ')
          ..write('metresEstimated: $metresEstimated, ')
          ..write('bestKmSeconds: $bestKmSeconds, ')
          ..write('best5kSeconds: $best5kSeconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    startedAt,
    endedAt,
    pausedAt,
    pausedSeconds,
    count,
    sport,
    result,
    ourScore,
    theirScore,
    steps,
    metres,
    metresEstimated,
    bestKmSeconds,
    best5kSeconds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.pausedAt == this.pausedAt &&
          other.pausedSeconds == this.pausedSeconds &&
          other.count == this.count &&
          other.sport == this.sport &&
          other.result == this.result &&
          other.ourScore == this.ourScore &&
          other.theirScore == this.theirScore &&
          other.steps == this.steps &&
          other.metres == this.metres &&
          other.metresEstimated == this.metresEstimated &&
          other.bestKmSeconds == this.bestKmSeconds &&
          other.best5kSeconds == this.best5kSeconds);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<DateTime?> pausedAt;
  final Value<int> pausedSeconds;
  final Value<int?> count;
  final Value<Sport?> sport;
  final Value<MatchResult?> result;
  final Value<int?> ourScore;
  final Value<int?> theirScore;
  final Value<int?> steps;
  final Value<double?> metres;
  final Value<bool> metresEstimated;
  final Value<int?> bestKmSeconds;
  final Value<int?> best5kSeconds;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.pausedSeconds = const Value.absent(),
    this.count = const Value.absent(),
    this.sport = const Value.absent(),
    this.result = const Value.absent(),
    this.ourScore = const Value.absent(),
    this.theirScore = const Value.absent(),
    this.steps = const Value.absent(),
    this.metres = const Value.absent(),
    this.metresEstimated = const Value.absent(),
    this.bestKmSeconds = const Value.absent(),
    this.best5kSeconds = const Value.absent(),
  });
  SessionsCompanion.insert({
    this.id = const Value.absent(),
    required int profileId,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.pausedSeconds = const Value.absent(),
    this.count = const Value.absent(),
    this.sport = const Value.absent(),
    this.result = const Value.absent(),
    this.ourScore = const Value.absent(),
    this.theirScore = const Value.absent(),
    this.steps = const Value.absent(),
    this.metres = const Value.absent(),
    this.metresEstimated = const Value.absent(),
    this.bestKmSeconds = const Value.absent(),
    this.best5kSeconds = const Value.absent(),
  }) : profileId = Value(profileId),
       startedAt = Value(startedAt);
  static Insertable<Session> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<DateTime>? pausedAt,
    Expression<int>? pausedSeconds,
    Expression<int>? count,
    Expression<String>? sport,
    Expression<String>? result,
    Expression<int>? ourScore,
    Expression<int>? theirScore,
    Expression<int>? steps,
    Expression<double>? metres,
    Expression<bool>? metresEstimated,
    Expression<int>? bestKmSeconds,
    Expression<int>? best5kSeconds,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (pausedAt != null) 'paused_at': pausedAt,
      if (pausedSeconds != null) 'paused_seconds': pausedSeconds,
      if (count != null) 'count': count,
      if (sport != null) 'sport': sport,
      if (result != null) 'result': result,
      if (ourScore != null) 'our_score': ourScore,
      if (theirScore != null) 'their_score': theirScore,
      if (steps != null) 'steps': steps,
      if (metres != null) 'metres': metres,
      if (metresEstimated != null) 'metres_estimated': metresEstimated,
      if (bestKmSeconds != null) 'best_km_seconds': bestKmSeconds,
      if (best5kSeconds != null) 'best5k_seconds': best5kSeconds,
    });
  }

  SessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? profileId,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<DateTime?>? pausedAt,
    Value<int>? pausedSeconds,
    Value<int?>? count,
    Value<Sport?>? sport,
    Value<MatchResult?>? result,
    Value<int?>? ourScore,
    Value<int?>? theirScore,
    Value<int?>? steps,
    Value<double?>? metres,
    Value<bool>? metresEstimated,
    Value<int?>? bestKmSeconds,
    Value<int?>? best5kSeconds,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      pausedAt: pausedAt ?? this.pausedAt,
      pausedSeconds: pausedSeconds ?? this.pausedSeconds,
      count: count ?? this.count,
      sport: sport ?? this.sport,
      result: result ?? this.result,
      ourScore: ourScore ?? this.ourScore,
      theirScore: theirScore ?? this.theirScore,
      steps: steps ?? this.steps,
      metres: metres ?? this.metres,
      metresEstimated: metresEstimated ?? this.metresEstimated,
      bestKmSeconds: bestKmSeconds ?? this.bestKmSeconds,
      best5kSeconds: best5kSeconds ?? this.best5kSeconds,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (pausedAt.present) {
      map['paused_at'] = Variable<DateTime>(pausedAt.value);
    }
    if (pausedSeconds.present) {
      map['paused_seconds'] = Variable<int>(pausedSeconds.value);
    }
    if (count.present) {
      map['count'] = Variable<int>(count.value);
    }
    if (sport.present) {
      map['sport'] = Variable<String>(
        $SessionsTable.$convertersportn.toSql(sport.value),
      );
    }
    if (result.present) {
      map['result'] = Variable<String>(
        $SessionsTable.$converterresultn.toSql(result.value),
      );
    }
    if (ourScore.present) {
      map['our_score'] = Variable<int>(ourScore.value);
    }
    if (theirScore.present) {
      map['their_score'] = Variable<int>(theirScore.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (metres.present) {
      map['metres'] = Variable<double>(metres.value);
    }
    if (metresEstimated.present) {
      map['metres_estimated'] = Variable<bool>(metresEstimated.value);
    }
    if (bestKmSeconds.present) {
      map['best_km_seconds'] = Variable<int>(bestKmSeconds.value);
    }
    if (best5kSeconds.present) {
      map['best5k_seconds'] = Variable<int>(best5kSeconds.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('pausedSeconds: $pausedSeconds, ')
          ..write('count: $count, ')
          ..write('sport: $sport, ')
          ..write('result: $result, ')
          ..write('ourScore: $ourScore, ')
          ..write('theirScore: $theirScore, ')
          ..write('steps: $steps, ')
          ..write('metres: $metres, ')
          ..write('metresEstimated: $metresEstimated, ')
          ..write('bestKmSeconds: $bestKmSeconds, ')
          ..write('best5kSeconds: $best5kSeconds')
          ..write(')'))
        .toString();
  }
}

class $RoutesTable extends Routes with TableInfo<$RoutesTable, Route> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pointsMeta = const VerificationMeta('points');
  @override
  late final GeneratedColumn<String> points = GeneratedColumn<String>(
    'points',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [sessionId, points];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Route> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('points')) {
      context.handle(
        _pointsMeta,
        points.isAcceptableOrUnknown(data['points']!, _pointsMeta),
      );
    } else if (isInserting) {
      context.missing(_pointsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  Route map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Route(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      points: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}points'],
      )!,
    );
  }

  @override
  $RoutesTable createAlias(String alias) {
    return $RoutesTable(attachedDatabase, alias);
  }
}

class Route extends DataClass implements Insertable<Route> {
  final int sessionId;
  final String points;
  const Route({required this.sessionId, required this.points});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<int>(sessionId);
    map['points'] = Variable<String>(points);
    return map;
  }

  RoutesCompanion toCompanion(bool nullToAbsent) {
    return RoutesCompanion(sessionId: Value(sessionId), points: Value(points));
  }

  factory Route.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Route(
      sessionId: serializer.fromJson<int>(json['sessionId']),
      points: serializer.fromJson<String>(json['points']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<int>(sessionId),
      'points': serializer.toJson<String>(points),
    };
  }

  Route copyWith({int? sessionId, String? points}) => Route(
    sessionId: sessionId ?? this.sessionId,
    points: points ?? this.points,
  );
  Route copyWithCompanion(RoutesCompanion data) {
    return Route(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      points: data.points.present ? data.points.value : this.points,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Route(')
          ..write('sessionId: $sessionId, ')
          ..write('points: $points')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sessionId, points);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Route &&
          other.sessionId == this.sessionId &&
          other.points == this.points);
}

class RoutesCompanion extends UpdateCompanion<Route> {
  final Value<int> sessionId;
  final Value<String> points;
  const RoutesCompanion({
    this.sessionId = const Value.absent(),
    this.points = const Value.absent(),
  });
  RoutesCompanion.insert({
    this.sessionId = const Value.absent(),
    required String points,
  }) : points = Value(points);
  static Insertable<Route> custom({
    Expression<int>? sessionId,
    Expression<String>? points,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (points != null) 'points': points,
    });
  }

  RoutesCompanion copyWith({Value<int>? sessionId, Value<String>? points}) {
    return RoutesCompanion(
      sessionId: sessionId ?? this.sessionId,
      points: points ?? this.points,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (points.present) {
      map['points'] = Variable<String>(points.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutesCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('points: $points')
          ..write(')'))
        .toString();
  }
}

class $DayMarksTable extends DayMarks with TableInfo<$DayMarksTable, DayMark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DayMarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DayType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DayType>($DayMarksTable.$convertertype);
  @override
  List<GeneratedColumn> get $columns => [profileId, day, type];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'day_marks';
  @override
  VerificationContext validateIntegrity(
    Insertable<DayMark> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, day};
  @override
  DayMark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DayMark(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      type: $DayMarksTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
    );
  }

  @override
  $DayMarksTable createAlias(String alias) {
    return $DayMarksTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DayType, String, String> $convertertype =
      const EnumNameConverter<DayType>(DayType.values);
}

class DayMark extends DataClass implements Insertable<DayMark> {
  final int profileId;

  /// Local calendar day from [dayKey], so time zones cannot shift it.
  final String day;
  final DayType type;
  const DayMark({
    required this.profileId,
    required this.day,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<int>(profileId);
    map['day'] = Variable<String>(day);
    {
      map['type'] = Variable<String>($DayMarksTable.$convertertype.toSql(type));
    }
    return map;
  }

  DayMarksCompanion toCompanion(bool nullToAbsent) {
    return DayMarksCompanion(
      profileId: Value(profileId),
      day: Value(day),
      type: Value(type),
    );
  }

  factory DayMark.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DayMark(
      profileId: serializer.fromJson<int>(json['profileId']),
      day: serializer.fromJson<String>(json['day']),
      type: $DayMarksTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<int>(profileId),
      'day': serializer.toJson<String>(day),
      'type': serializer.toJson<String>(
        $DayMarksTable.$convertertype.toJson(type),
      ),
    };
  }

  DayMark copyWith({int? profileId, String? day, DayType? type}) => DayMark(
    profileId: profileId ?? this.profileId,
    day: day ?? this.day,
    type: type ?? this.type,
  );
  DayMark copyWithCompanion(DayMarksCompanion data) {
    return DayMark(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      day: data.day.present ? data.day.value : this.day,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DayMark(')
          ..write('profileId: $profileId, ')
          ..write('day: $day, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, day, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DayMark &&
          other.profileId == this.profileId &&
          other.day == this.day &&
          other.type == this.type);
}

class DayMarksCompanion extends UpdateCompanion<DayMark> {
  final Value<int> profileId;
  final Value<String> day;
  final Value<DayType> type;
  final Value<int> rowid;
  const DayMarksCompanion({
    this.profileId = const Value.absent(),
    this.day = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DayMarksCompanion.insert({
    required int profileId,
    required String day,
    required DayType type,
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       day = Value(day),
       type = Value(type);
  static Insertable<DayMark> custom({
    Expression<int>? profileId,
    Expression<String>? day,
    Expression<String>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (day != null) 'day': day,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DayMarksCompanion copyWith({
    Value<int>? profileId,
    Value<String>? day,
    Value<DayType>? type,
    Value<int>? rowid,
  }) {
    return DayMarksCompanion(
      profileId: profileId ?? this.profileId,
      day: day ?? this.day,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $DayMarksTable.$convertertype.toSql(type.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DayMarksCompanion(')
          ..write('profileId: $profileId, ')
          ..write('day: $day, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, AppSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    check: () => id.equals(1),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _activeProfileIdMeta = const VerificationMeta(
    'activeProfileId',
  );
  @override
  late final GeneratedColumn<int> activeProfileId = GeneratedColumn<int>(
    'active_profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id)',
    ),
  );
  static const VerificationMeta _milesMeta = const VerificationMeta('miles');
  @override
  late final GeneratedColumn<bool> miles = GeneratedColumn<bool>(
    'miles',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("miles" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _strideMetresMeta = const VerificationMeta(
    'strideMetres',
  );
  @override
  late final GeneratedColumn<double> strideMetres = GeneratedColumn<double>(
    'stride_metres',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoPauseMeta = const VerificationMeta(
    'autoPause',
  );
  @override
  late final GeneratedColumn<bool> autoPause = GeneratedColumn<bool>(
    'auto_pause',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_pause" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _voiceMeta = const VerificationMeta('voice');
  @override
  late final GeneratedColumn<bool> voice = GeneratedColumn<bool>(
    'voice',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("voice" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _healthSyncMeta = const VerificationMeta(
    'healthSync',
  );
  @override
  late final GeneratedColumn<bool> healthSync = GeneratedColumn<bool>(
    'health_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("health_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    activeProfileId,
    miles,
    weightKg,
    strideMetres,
    autoPause,
    voice,
    healthSync,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettings> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('active_profile_id')) {
      context.handle(
        _activeProfileIdMeta,
        activeProfileId.isAcceptableOrUnknown(
          data['active_profile_id']!,
          _activeProfileIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activeProfileIdMeta);
    }
    if (data.containsKey('miles')) {
      context.handle(
        _milesMeta,
        miles.isAcceptableOrUnknown(data['miles']!, _milesMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('stride_metres')) {
      context.handle(
        _strideMetresMeta,
        strideMetres.isAcceptableOrUnknown(
          data['stride_metres']!,
          _strideMetresMeta,
        ),
      );
    }
    if (data.containsKey('auto_pause')) {
      context.handle(
        _autoPauseMeta,
        autoPause.isAcceptableOrUnknown(data['auto_pause']!, _autoPauseMeta),
      );
    }
    if (data.containsKey('voice')) {
      context.handle(
        _voiceMeta,
        voice.isAcceptableOrUnknown(data['voice']!, _voiceMeta),
      );
    }
    if (data.containsKey('health_sync')) {
      context.handle(
        _healthSyncMeta,
        healthSync.isAcceptableOrUnknown(data['health_sync']!, _healthSyncMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettings(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      activeProfileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_profile_id'],
      )!,
      miles: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}miles'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      strideMetres: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stride_metres'],
      ),
      autoPause: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_pause'],
      )!,
      voice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}voice'],
      )!,
      healthSync: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}health_sync'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class AppSettings extends DataClass implements Insertable<AppSettings> {
  final int id;
  final int activeProfileId;
  final bool miles;
  final double? weightKg;
  final double? strideMetres;
  final bool autoPause;
  final bool voice;
  final bool healthSync;
  const AppSettings({
    required this.id,
    required this.activeProfileId,
    required this.miles,
    this.weightKg,
    this.strideMetres,
    required this.autoPause,
    required this.voice,
    required this.healthSync,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['active_profile_id'] = Variable<int>(activeProfileId);
    map['miles'] = Variable<bool>(miles);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || strideMetres != null) {
      map['stride_metres'] = Variable<double>(strideMetres);
    }
    map['auto_pause'] = Variable<bool>(autoPause);
    map['voice'] = Variable<bool>(voice);
    map['health_sync'] = Variable<bool>(healthSync);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      activeProfileId: Value(activeProfileId),
      miles: Value(miles),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      strideMetres: strideMetres == null && nullToAbsent
          ? const Value.absent()
          : Value(strideMetres),
      autoPause: Value(autoPause),
      voice: Value(voice),
      healthSync: Value(healthSync),
    );
  }

  factory AppSettings.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettings(
      id: serializer.fromJson<int>(json['id']),
      activeProfileId: serializer.fromJson<int>(json['activeProfileId']),
      miles: serializer.fromJson<bool>(json['miles']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      strideMetres: serializer.fromJson<double?>(json['strideMetres']),
      autoPause: serializer.fromJson<bool>(json['autoPause']),
      voice: serializer.fromJson<bool>(json['voice']),
      healthSync: serializer.fromJson<bool>(json['healthSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'activeProfileId': serializer.toJson<int>(activeProfileId),
      'miles': serializer.toJson<bool>(miles),
      'weightKg': serializer.toJson<double?>(weightKg),
      'strideMetres': serializer.toJson<double?>(strideMetres),
      'autoPause': serializer.toJson<bool>(autoPause),
      'voice': serializer.toJson<bool>(voice),
      'healthSync': serializer.toJson<bool>(healthSync),
    };
  }

  AppSettings copyWith({
    int? id,
    int? activeProfileId,
    bool? miles,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> strideMetres = const Value.absent(),
    bool? autoPause,
    bool? voice,
    bool? healthSync,
  }) => AppSettings(
    id: id ?? this.id,
    activeProfileId: activeProfileId ?? this.activeProfileId,
    miles: miles ?? this.miles,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    strideMetres: strideMetres.present ? strideMetres.value : this.strideMetres,
    autoPause: autoPause ?? this.autoPause,
    voice: voice ?? this.voice,
    healthSync: healthSync ?? this.healthSync,
  );
  AppSettings copyWithCompanion(SettingsCompanion data) {
    return AppSettings(
      id: data.id.present ? data.id.value : this.id,
      activeProfileId: data.activeProfileId.present
          ? data.activeProfileId.value
          : this.activeProfileId,
      miles: data.miles.present ? data.miles.value : this.miles,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      strideMetres: data.strideMetres.present
          ? data.strideMetres.value
          : this.strideMetres,
      autoPause: data.autoPause.present ? data.autoPause.value : this.autoPause,
      voice: data.voice.present ? data.voice.value : this.voice,
      healthSync: data.healthSync.present
          ? data.healthSync.value
          : this.healthSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettings(')
          ..write('id: $id, ')
          ..write('activeProfileId: $activeProfileId, ')
          ..write('miles: $miles, ')
          ..write('weightKg: $weightKg, ')
          ..write('strideMetres: $strideMetres, ')
          ..write('autoPause: $autoPause, ')
          ..write('voice: $voice, ')
          ..write('healthSync: $healthSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    activeProfileId,
    miles,
    weightKg,
    strideMetres,
    autoPause,
    voice,
    healthSync,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettings &&
          other.id == this.id &&
          other.activeProfileId == this.activeProfileId &&
          other.miles == this.miles &&
          other.weightKg == this.weightKg &&
          other.strideMetres == this.strideMetres &&
          other.autoPause == this.autoPause &&
          other.voice == this.voice &&
          other.healthSync == this.healthSync);
}

class SettingsCompanion extends UpdateCompanion<AppSettings> {
  final Value<int> id;
  final Value<int> activeProfileId;
  final Value<bool> miles;
  final Value<double?> weightKg;
  final Value<double?> strideMetres;
  final Value<bool> autoPause;
  final Value<bool> voice;
  final Value<bool> healthSync;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.activeProfileId = const Value.absent(),
    this.miles = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.strideMetres = const Value.absent(),
    this.autoPause = const Value.absent(),
    this.voice = const Value.absent(),
    this.healthSync = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    required int activeProfileId,
    this.miles = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.strideMetres = const Value.absent(),
    this.autoPause = const Value.absent(),
    this.voice = const Value.absent(),
    this.healthSync = const Value.absent(),
  }) : activeProfileId = Value(activeProfileId);
  static Insertable<AppSettings> custom({
    Expression<int>? id,
    Expression<int>? activeProfileId,
    Expression<bool>? miles,
    Expression<double>? weightKg,
    Expression<double>? strideMetres,
    Expression<bool>? autoPause,
    Expression<bool>? voice,
    Expression<bool>? healthSync,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activeProfileId != null) 'active_profile_id': activeProfileId,
      if (miles != null) 'miles': miles,
      if (weightKg != null) 'weight_kg': weightKg,
      if (strideMetres != null) 'stride_metres': strideMetres,
      if (autoPause != null) 'auto_pause': autoPause,
      if (voice != null) 'voice': voice,
      if (healthSync != null) 'health_sync': healthSync,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? activeProfileId,
    Value<bool>? miles,
    Value<double?>? weightKg,
    Value<double?>? strideMetres,
    Value<bool>? autoPause,
    Value<bool>? voice,
    Value<bool>? healthSync,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      activeProfileId: activeProfileId ?? this.activeProfileId,
      miles: miles ?? this.miles,
      weightKg: weightKg ?? this.weightKg,
      strideMetres: strideMetres ?? this.strideMetres,
      autoPause: autoPause ?? this.autoPause,
      voice: voice ?? this.voice,
      healthSync: healthSync ?? this.healthSync,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (activeProfileId.present) {
      map['active_profile_id'] = Variable<int>(activeProfileId.value);
    }
    if (miles.present) {
      map['miles'] = Variable<bool>(miles.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (strideMetres.present) {
      map['stride_metres'] = Variable<double>(strideMetres.value);
    }
    if (autoPause.present) {
      map['auto_pause'] = Variable<bool>(autoPause.value);
    }
    if (voice.present) {
      map['voice'] = Variable<bool>(voice.value);
    }
    if (healthSync.present) {
      map['health_sync'] = Variable<bool>(healthSync.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('activeProfileId: $activeProfileId, ')
          ..write('miles: $miles, ')
          ..write('weightKg: $weightKg, ')
          ..write('strideMetres: $strideMetres, ')
          ..write('autoPause: $autoPause, ')
          ..write('voice: $voice, ')
          ..write('healthSync: $healthSync')
          ..write(')'))
        .toString();
  }
}

class $RoutinesTable extends Routines with TableInfo<$RoutinesTable, Routine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blocksMeta = const VerificationMeta('blocks');
  @override
  late final GeneratedColumn<String> blocks = GeneratedColumn<String>(
    'blocks',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, emoji, blocks];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routines';
  @override
  VerificationContext validateIntegrity(
    Insertable<Routine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    } else if (isInserting) {
      context.missing(_emojiMeta);
    }
    if (data.containsKey('blocks')) {
      context.handle(
        _blocksMeta,
        blocks.isAcceptableOrUnknown(data['blocks']!, _blocksMeta),
      );
    } else if (isInserting) {
      context.missing(_blocksMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Routine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Routine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      )!,
      blocks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blocks'],
      )!,
    );
  }

  @override
  $RoutinesTable createAlias(String alias) {
    return $RoutinesTable(attachedDatabase, alias);
  }
}

class Routine extends DataClass implements Insertable<Routine> {
  final int id;
  final String name;
  final String emoji;

  /// See `encodeBlocks`.
  final String blocks;
  const Routine({
    required this.id,
    required this.name,
    required this.emoji,
    required this.blocks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['emoji'] = Variable<String>(emoji);
    map['blocks'] = Variable<String>(blocks);
    return map;
  }

  RoutinesCompanion toCompanion(bool nullToAbsent) {
    return RoutinesCompanion(
      id: Value(id),
      name: Value(name),
      emoji: Value(emoji),
      blocks: Value(blocks),
    );
  }

  factory Routine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Routine(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      emoji: serializer.fromJson<String>(json['emoji']),
      blocks: serializer.fromJson<String>(json['blocks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'emoji': serializer.toJson<String>(emoji),
      'blocks': serializer.toJson<String>(blocks),
    };
  }

  Routine copyWith({int? id, String? name, String? emoji, String? blocks}) =>
      Routine(
        id: id ?? this.id,
        name: name ?? this.name,
        emoji: emoji ?? this.emoji,
        blocks: blocks ?? this.blocks,
      );
  Routine copyWithCompanion(RoutinesCompanion data) {
    return Routine(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      blocks: data.blocks.present ? data.blocks.value : this.blocks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Routine(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('blocks: $blocks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, emoji, blocks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Routine &&
          other.id == this.id &&
          other.name == this.name &&
          other.emoji == this.emoji &&
          other.blocks == this.blocks);
}

class RoutinesCompanion extends UpdateCompanion<Routine> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> emoji;
  final Value<String> blocks;
  const RoutinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.emoji = const Value.absent(),
    this.blocks = const Value.absent(),
  });
  RoutinesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String emoji,
    required String blocks,
  }) : name = Value(name),
       emoji = Value(emoji),
       blocks = Value(blocks);
  static Insertable<Routine> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? emoji,
    Expression<String>? blocks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (emoji != null) 'emoji': emoji,
      if (blocks != null) 'blocks': blocks,
    });
  }

  RoutinesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? emoji,
    Value<String>? blocks,
  }) {
    return RoutinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      blocks: blocks ?? this.blocks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (blocks.present) {
      map['blocks'] = Variable<String>(blocks.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('blocks: $blocks')
          ..write(')'))
        .toString();
  }
}

class $RoutineRunsTable extends RoutineRuns
    with TableInfo<$RoutineRunsTable, RoutineRun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutineRunsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _courseKeyMeta = const VerificationMeta(
    'courseKey',
  );
  @override
  late final GeneratedColumn<String> courseKey = GeneratedColumn<String>(
    'course_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _courseDayMeta = const VerificationMeta(
    'courseDay',
  );
  @override
  late final GeneratedColumn<int> courseDay = GeneratedColumn<int>(
    'course_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<String> steps = GeneratedColumn<String>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepIndexMeta = const VerificationMeta(
    'stepIndex',
  );
  @override
  late final GeneratedColumn<int> stepIndex = GeneratedColumn<int>(
    'step_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _stepStartedAtMeta = const VerificationMeta(
    'stepStartedAt',
  );
  @override
  late final GeneratedColumn<DateTime> stepStartedAt =
      GeneratedColumn<DateTime>(
        'step_started_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _stepPausedSecondsMeta = const VerificationMeta(
    'stepPausedSeconds',
  );
  @override
  late final GeneratedColumn<int> stepPausedSeconds = GeneratedColumn<int>(
    'step_paused_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pausedAtMeta = const VerificationMeta(
    'pausedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pausedAt = GeneratedColumn<DateTime>(
    'paused_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepMetresMeta = const VerificationMeta(
    'stepMetres',
  );
  @override
  late final GeneratedColumn<double> stepMetres = GeneratedColumn<double>(
    'step_metres',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _joggingMeta = const VerificationMeta(
    'jogging',
  );
  @override
  late final GeneratedColumn<bool> jogging = GeneratedColumn<bool>(
    'jogging',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("jogging" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _phaseAtMeta = const VerificationMeta(
    'phaseAt',
  );
  @override
  late final GeneratedColumn<int> phaseAt = GeneratedColumn<int>(
    'phase_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _jogSecondsMeta = const VerificationMeta(
    'jogSeconds',
  );
  @override
  late final GeneratedColumn<int> jogSeconds = GeneratedColumn<int>(
    'jog_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _jogSessionIdMeta = const VerificationMeta(
    'jogSessionId',
  );
  @override
  late final GeneratedColumn<int> jogSessionId = GeneratedColumn<int>(
    'jog_session_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _logMeta = const VerificationMeta('log');
  @override
  late final GeneratedColumn<String> log = GeneratedColumn<String>(
    'log',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    courseKey,
    courseDay,
    title,
    emoji,
    steps,
    startedAt,
    endedAt,
    stepIndex,
    stepStartedAt,
    stepPausedSeconds,
    pausedAt,
    stepMetres,
    jogging,
    phaseAt,
    jogSeconds,
    jogSessionId,
    log,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineRun> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    }
    if (data.containsKey('course_key')) {
      context.handle(
        _courseKeyMeta,
        courseKey.isAcceptableOrUnknown(data['course_key']!, _courseKeyMeta),
      );
    }
    if (data.containsKey('course_day')) {
      context.handle(
        _courseDayMeta,
        courseDay.isAcceptableOrUnknown(data['course_day']!, _courseDayMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    } else if (isInserting) {
      context.missing(_emojiMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('step_index')) {
      context.handle(
        _stepIndexMeta,
        stepIndex.isAcceptableOrUnknown(data['step_index']!, _stepIndexMeta),
      );
    }
    if (data.containsKey('step_started_at')) {
      context.handle(
        _stepStartedAtMeta,
        stepStartedAt.isAcceptableOrUnknown(
          data['step_started_at']!,
          _stepStartedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stepStartedAtMeta);
    }
    if (data.containsKey('step_paused_seconds')) {
      context.handle(
        _stepPausedSecondsMeta,
        stepPausedSeconds.isAcceptableOrUnknown(
          data['step_paused_seconds']!,
          _stepPausedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('paused_at')) {
      context.handle(
        _pausedAtMeta,
        pausedAt.isAcceptableOrUnknown(data['paused_at']!, _pausedAtMeta),
      );
    }
    if (data.containsKey('step_metres')) {
      context.handle(
        _stepMetresMeta,
        stepMetres.isAcceptableOrUnknown(data['step_metres']!, _stepMetresMeta),
      );
    }
    if (data.containsKey('jogging')) {
      context.handle(
        _joggingMeta,
        jogging.isAcceptableOrUnknown(data['jogging']!, _joggingMeta),
      );
    }
    if (data.containsKey('phase_at')) {
      context.handle(
        _phaseAtMeta,
        phaseAt.isAcceptableOrUnknown(data['phase_at']!, _phaseAtMeta),
      );
    }
    if (data.containsKey('jog_seconds')) {
      context.handle(
        _jogSecondsMeta,
        jogSeconds.isAcceptableOrUnknown(data['jog_seconds']!, _jogSecondsMeta),
      );
    }
    if (data.containsKey('jog_session_id')) {
      context.handle(
        _jogSessionIdMeta,
        jogSessionId.isAcceptableOrUnknown(
          data['jog_session_id']!,
          _jogSessionIdMeta,
        ),
      );
    }
    if (data.containsKey('log')) {
      context.handle(
        _logMeta,
        log.isAcceptableOrUnknown(data['log']!, _logMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineRun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineRun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      ),
      courseKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_key'],
      ),
      courseDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}course_day'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}steps'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      stepIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_index'],
      )!,
      stepStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}step_started_at'],
      )!,
      stepPausedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_paused_seconds'],
      )!,
      pausedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paused_at'],
      ),
      stepMetres: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}step_metres'],
      )!,
      jogging: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}jogging'],
      )!,
      phaseAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}phase_at'],
      )!,
      jogSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jog_seconds'],
      )!,
      jogSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jog_session_id'],
      ),
      log: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log'],
      )!,
    );
  }

  @override
  $RoutineRunsTable createAlias(String alias) {
    return $RoutineRunsTable(attachedDatabase, alias);
  }
}

class RoutineRun extends DataClass implements Insertable<RoutineRun> {
  final int id;
  final int? routineId;
  final String? courseKey;
  final int? courseDay;
  final String title;
  final String emoji;

  /// The steps as they were at the start, so later edits do not disturb a run.
  final String steps;
  final DateTime startedAt;
  final DateTime? endedAt;

  /// Equal to the number of steps once the last one is done.
  final int stepIndex;
  final DateTime stepStartedAt;
  final int stepPausedSeconds;
  final DateTime? pausedAt;

  /// Distance already covered when the current step began.
  final double stepMetres;

  /// The run/walk switch: is it a jog now, since when, and the total so far.
  final bool jogging;
  final int phaseAt;
  final int jogSeconds;

  /// The jogging session that collects the walk and jog steps.
  final int? jogSessionId;

  /// See `encodeLog`.
  final String log;
  const RoutineRun({
    required this.id,
    this.routineId,
    this.courseKey,
    this.courseDay,
    required this.title,
    required this.emoji,
    required this.steps,
    required this.startedAt,
    this.endedAt,
    required this.stepIndex,
    required this.stepStartedAt,
    required this.stepPausedSeconds,
    this.pausedAt,
    required this.stepMetres,
    required this.jogging,
    required this.phaseAt,
    required this.jogSeconds,
    this.jogSessionId,
    required this.log,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<int>(routineId);
    }
    if (!nullToAbsent || courseKey != null) {
      map['course_key'] = Variable<String>(courseKey);
    }
    if (!nullToAbsent || courseDay != null) {
      map['course_day'] = Variable<int>(courseDay);
    }
    map['title'] = Variable<String>(title);
    map['emoji'] = Variable<String>(emoji);
    map['steps'] = Variable<String>(steps);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['step_index'] = Variable<int>(stepIndex);
    map['step_started_at'] = Variable<DateTime>(stepStartedAt);
    map['step_paused_seconds'] = Variable<int>(stepPausedSeconds);
    if (!nullToAbsent || pausedAt != null) {
      map['paused_at'] = Variable<DateTime>(pausedAt);
    }
    map['step_metres'] = Variable<double>(stepMetres);
    map['jogging'] = Variable<bool>(jogging);
    map['phase_at'] = Variable<int>(phaseAt);
    map['jog_seconds'] = Variable<int>(jogSeconds);
    if (!nullToAbsent || jogSessionId != null) {
      map['jog_session_id'] = Variable<int>(jogSessionId);
    }
    map['log'] = Variable<String>(log);
    return map;
  }

  RoutineRunsCompanion toCompanion(bool nullToAbsent) {
    return RoutineRunsCompanion(
      id: Value(id),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
      courseKey: courseKey == null && nullToAbsent
          ? const Value.absent()
          : Value(courseKey),
      courseDay: courseDay == null && nullToAbsent
          ? const Value.absent()
          : Value(courseDay),
      title: Value(title),
      emoji: Value(emoji),
      steps: Value(steps),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      stepIndex: Value(stepIndex),
      stepStartedAt: Value(stepStartedAt),
      stepPausedSeconds: Value(stepPausedSeconds),
      pausedAt: pausedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedAt),
      stepMetres: Value(stepMetres),
      jogging: Value(jogging),
      phaseAt: Value(phaseAt),
      jogSeconds: Value(jogSeconds),
      jogSessionId: jogSessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(jogSessionId),
      log: Value(log),
    );
  }

  factory RoutineRun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineRun(
      id: serializer.fromJson<int>(json['id']),
      routineId: serializer.fromJson<int?>(json['routineId']),
      courseKey: serializer.fromJson<String?>(json['courseKey']),
      courseDay: serializer.fromJson<int?>(json['courseDay']),
      title: serializer.fromJson<String>(json['title']),
      emoji: serializer.fromJson<String>(json['emoji']),
      steps: serializer.fromJson<String>(json['steps']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      stepIndex: serializer.fromJson<int>(json['stepIndex']),
      stepStartedAt: serializer.fromJson<DateTime>(json['stepStartedAt']),
      stepPausedSeconds: serializer.fromJson<int>(json['stepPausedSeconds']),
      pausedAt: serializer.fromJson<DateTime?>(json['pausedAt']),
      stepMetres: serializer.fromJson<double>(json['stepMetres']),
      jogging: serializer.fromJson<bool>(json['jogging']),
      phaseAt: serializer.fromJson<int>(json['phaseAt']),
      jogSeconds: serializer.fromJson<int>(json['jogSeconds']),
      jogSessionId: serializer.fromJson<int?>(json['jogSessionId']),
      log: serializer.fromJson<String>(json['log']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'routineId': serializer.toJson<int?>(routineId),
      'courseKey': serializer.toJson<String?>(courseKey),
      'courseDay': serializer.toJson<int?>(courseDay),
      'title': serializer.toJson<String>(title),
      'emoji': serializer.toJson<String>(emoji),
      'steps': serializer.toJson<String>(steps),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'stepIndex': serializer.toJson<int>(stepIndex),
      'stepStartedAt': serializer.toJson<DateTime>(stepStartedAt),
      'stepPausedSeconds': serializer.toJson<int>(stepPausedSeconds),
      'pausedAt': serializer.toJson<DateTime?>(pausedAt),
      'stepMetres': serializer.toJson<double>(stepMetres),
      'jogging': serializer.toJson<bool>(jogging),
      'phaseAt': serializer.toJson<int>(phaseAt),
      'jogSeconds': serializer.toJson<int>(jogSeconds),
      'jogSessionId': serializer.toJson<int?>(jogSessionId),
      'log': serializer.toJson<String>(log),
    };
  }

  RoutineRun copyWith({
    int? id,
    Value<int?> routineId = const Value.absent(),
    Value<String?> courseKey = const Value.absent(),
    Value<int?> courseDay = const Value.absent(),
    String? title,
    String? emoji,
    String? steps,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    int? stepIndex,
    DateTime? stepStartedAt,
    int? stepPausedSeconds,
    Value<DateTime?> pausedAt = const Value.absent(),
    double? stepMetres,
    bool? jogging,
    int? phaseAt,
    int? jogSeconds,
    Value<int?> jogSessionId = const Value.absent(),
    String? log,
  }) => RoutineRun(
    id: id ?? this.id,
    routineId: routineId.present ? routineId.value : this.routineId,
    courseKey: courseKey.present ? courseKey.value : this.courseKey,
    courseDay: courseDay.present ? courseDay.value : this.courseDay,
    title: title ?? this.title,
    emoji: emoji ?? this.emoji,
    steps: steps ?? this.steps,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    stepIndex: stepIndex ?? this.stepIndex,
    stepStartedAt: stepStartedAt ?? this.stepStartedAt,
    stepPausedSeconds: stepPausedSeconds ?? this.stepPausedSeconds,
    pausedAt: pausedAt.present ? pausedAt.value : this.pausedAt,
    stepMetres: stepMetres ?? this.stepMetres,
    jogging: jogging ?? this.jogging,
    phaseAt: phaseAt ?? this.phaseAt,
    jogSeconds: jogSeconds ?? this.jogSeconds,
    jogSessionId: jogSessionId.present ? jogSessionId.value : this.jogSessionId,
    log: log ?? this.log,
  );
  RoutineRun copyWithCompanion(RoutineRunsCompanion data) {
    return RoutineRun(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      courseKey: data.courseKey.present ? data.courseKey.value : this.courseKey,
      courseDay: data.courseDay.present ? data.courseDay.value : this.courseDay,
      title: data.title.present ? data.title.value : this.title,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      steps: data.steps.present ? data.steps.value : this.steps,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      stepIndex: data.stepIndex.present ? data.stepIndex.value : this.stepIndex,
      stepStartedAt: data.stepStartedAt.present
          ? data.stepStartedAt.value
          : this.stepStartedAt,
      stepPausedSeconds: data.stepPausedSeconds.present
          ? data.stepPausedSeconds.value
          : this.stepPausedSeconds,
      pausedAt: data.pausedAt.present ? data.pausedAt.value : this.pausedAt,
      stepMetres: data.stepMetres.present
          ? data.stepMetres.value
          : this.stepMetres,
      jogging: data.jogging.present ? data.jogging.value : this.jogging,
      phaseAt: data.phaseAt.present ? data.phaseAt.value : this.phaseAt,
      jogSeconds: data.jogSeconds.present
          ? data.jogSeconds.value
          : this.jogSeconds,
      jogSessionId: data.jogSessionId.present
          ? data.jogSessionId.value
          : this.jogSessionId,
      log: data.log.present ? data.log.value : this.log,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineRun(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('courseKey: $courseKey, ')
          ..write('courseDay: $courseDay, ')
          ..write('title: $title, ')
          ..write('emoji: $emoji, ')
          ..write('steps: $steps, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('stepStartedAt: $stepStartedAt, ')
          ..write('stepPausedSeconds: $stepPausedSeconds, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('stepMetres: $stepMetres, ')
          ..write('jogging: $jogging, ')
          ..write('phaseAt: $phaseAt, ')
          ..write('jogSeconds: $jogSeconds, ')
          ..write('jogSessionId: $jogSessionId, ')
          ..write('log: $log')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    routineId,
    courseKey,
    courseDay,
    title,
    emoji,
    steps,
    startedAt,
    endedAt,
    stepIndex,
    stepStartedAt,
    stepPausedSeconds,
    pausedAt,
    stepMetres,
    jogging,
    phaseAt,
    jogSeconds,
    jogSessionId,
    log,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineRun &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.courseKey == this.courseKey &&
          other.courseDay == this.courseDay &&
          other.title == this.title &&
          other.emoji == this.emoji &&
          other.steps == this.steps &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.stepIndex == this.stepIndex &&
          other.stepStartedAt == this.stepStartedAt &&
          other.stepPausedSeconds == this.stepPausedSeconds &&
          other.pausedAt == this.pausedAt &&
          other.stepMetres == this.stepMetres &&
          other.jogging == this.jogging &&
          other.phaseAt == this.phaseAt &&
          other.jogSeconds == this.jogSeconds &&
          other.jogSessionId == this.jogSessionId &&
          other.log == this.log);
}

class RoutineRunsCompanion extends UpdateCompanion<RoutineRun> {
  final Value<int> id;
  final Value<int?> routineId;
  final Value<String?> courseKey;
  final Value<int?> courseDay;
  final Value<String> title;
  final Value<String> emoji;
  final Value<String> steps;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<int> stepIndex;
  final Value<DateTime> stepStartedAt;
  final Value<int> stepPausedSeconds;
  final Value<DateTime?> pausedAt;
  final Value<double> stepMetres;
  final Value<bool> jogging;
  final Value<int> phaseAt;
  final Value<int> jogSeconds;
  final Value<int?> jogSessionId;
  final Value<String> log;
  const RoutineRunsCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.courseKey = const Value.absent(),
    this.courseDay = const Value.absent(),
    this.title = const Value.absent(),
    this.emoji = const Value.absent(),
    this.steps = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.stepIndex = const Value.absent(),
    this.stepStartedAt = const Value.absent(),
    this.stepPausedSeconds = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.stepMetres = const Value.absent(),
    this.jogging = const Value.absent(),
    this.phaseAt = const Value.absent(),
    this.jogSeconds = const Value.absent(),
    this.jogSessionId = const Value.absent(),
    this.log = const Value.absent(),
  });
  RoutineRunsCompanion.insert({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.courseKey = const Value.absent(),
    this.courseDay = const Value.absent(),
    required String title,
    required String emoji,
    required String steps,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.stepIndex = const Value.absent(),
    required DateTime stepStartedAt,
    this.stepPausedSeconds = const Value.absent(),
    this.pausedAt = const Value.absent(),
    this.stepMetres = const Value.absent(),
    this.jogging = const Value.absent(),
    this.phaseAt = const Value.absent(),
    this.jogSeconds = const Value.absent(),
    this.jogSessionId = const Value.absent(),
    this.log = const Value.absent(),
  }) : title = Value(title),
       emoji = Value(emoji),
       steps = Value(steps),
       startedAt = Value(startedAt),
       stepStartedAt = Value(stepStartedAt);
  static Insertable<RoutineRun> custom({
    Expression<int>? id,
    Expression<int>? routineId,
    Expression<String>? courseKey,
    Expression<int>? courseDay,
    Expression<String>? title,
    Expression<String>? emoji,
    Expression<String>? steps,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? stepIndex,
    Expression<DateTime>? stepStartedAt,
    Expression<int>? stepPausedSeconds,
    Expression<DateTime>? pausedAt,
    Expression<double>? stepMetres,
    Expression<bool>? jogging,
    Expression<int>? phaseAt,
    Expression<int>? jogSeconds,
    Expression<int>? jogSessionId,
    Expression<String>? log,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (courseKey != null) 'course_key': courseKey,
      if (courseDay != null) 'course_day': courseDay,
      if (title != null) 'title': title,
      if (emoji != null) 'emoji': emoji,
      if (steps != null) 'steps': steps,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (stepIndex != null) 'step_index': stepIndex,
      if (stepStartedAt != null) 'step_started_at': stepStartedAt,
      if (stepPausedSeconds != null) 'step_paused_seconds': stepPausedSeconds,
      if (pausedAt != null) 'paused_at': pausedAt,
      if (stepMetres != null) 'step_metres': stepMetres,
      if (jogging != null) 'jogging': jogging,
      if (phaseAt != null) 'phase_at': phaseAt,
      if (jogSeconds != null) 'jog_seconds': jogSeconds,
      if (jogSessionId != null) 'jog_session_id': jogSessionId,
      if (log != null) 'log': log,
    });
  }

  RoutineRunsCompanion copyWith({
    Value<int>? id,
    Value<int?>? routineId,
    Value<String?>? courseKey,
    Value<int?>? courseDay,
    Value<String>? title,
    Value<String>? emoji,
    Value<String>? steps,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<int>? stepIndex,
    Value<DateTime>? stepStartedAt,
    Value<int>? stepPausedSeconds,
    Value<DateTime?>? pausedAt,
    Value<double>? stepMetres,
    Value<bool>? jogging,
    Value<int>? phaseAt,
    Value<int>? jogSeconds,
    Value<int?>? jogSessionId,
    Value<String>? log,
  }) {
    return RoutineRunsCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      courseKey: courseKey ?? this.courseKey,
      courseDay: courseDay ?? this.courseDay,
      title: title ?? this.title,
      emoji: emoji ?? this.emoji,
      steps: steps ?? this.steps,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      stepIndex: stepIndex ?? this.stepIndex,
      stepStartedAt: stepStartedAt ?? this.stepStartedAt,
      stepPausedSeconds: stepPausedSeconds ?? this.stepPausedSeconds,
      pausedAt: pausedAt ?? this.pausedAt,
      stepMetres: stepMetres ?? this.stepMetres,
      jogging: jogging ?? this.jogging,
      phaseAt: phaseAt ?? this.phaseAt,
      jogSeconds: jogSeconds ?? this.jogSeconds,
      jogSessionId: jogSessionId ?? this.jogSessionId,
      log: log ?? this.log,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (courseKey.present) {
      map['course_key'] = Variable<String>(courseKey.value);
    }
    if (courseDay.present) {
      map['course_day'] = Variable<int>(courseDay.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (steps.present) {
      map['steps'] = Variable<String>(steps.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (stepIndex.present) {
      map['step_index'] = Variable<int>(stepIndex.value);
    }
    if (stepStartedAt.present) {
      map['step_started_at'] = Variable<DateTime>(stepStartedAt.value);
    }
    if (stepPausedSeconds.present) {
      map['step_paused_seconds'] = Variable<int>(stepPausedSeconds.value);
    }
    if (pausedAt.present) {
      map['paused_at'] = Variable<DateTime>(pausedAt.value);
    }
    if (stepMetres.present) {
      map['step_metres'] = Variable<double>(stepMetres.value);
    }
    if (jogging.present) {
      map['jogging'] = Variable<bool>(jogging.value);
    }
    if (phaseAt.present) {
      map['phase_at'] = Variable<int>(phaseAt.value);
    }
    if (jogSeconds.present) {
      map['jog_seconds'] = Variable<int>(jogSeconds.value);
    }
    if (jogSessionId.present) {
      map['jog_session_id'] = Variable<int>(jogSessionId.value);
    }
    if (log.present) {
      map['log'] = Variable<String>(log.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineRunsCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('courseKey: $courseKey, ')
          ..write('courseDay: $courseDay, ')
          ..write('title: $title, ')
          ..write('emoji: $emoji, ')
          ..write('steps: $steps, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('stepStartedAt: $stepStartedAt, ')
          ..write('stepPausedSeconds: $stepPausedSeconds, ')
          ..write('pausedAt: $pausedAt, ')
          ..write('stepMetres: $stepMetres, ')
          ..write('jogging: $jogging, ')
          ..write('phaseAt: $phaseAt, ')
          ..write('jogSeconds: $jogSeconds, ')
          ..write('jogSessionId: $jogSessionId, ')
          ..write('log: $log')
          ..write(')'))
        .toString();
  }
}

class $CoursesTable extends Courses with TableInfo<$CoursesTable, Course> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CoursesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weeksMeta = const VerificationMeta('weeks');
  @override
  late final GeneratedColumn<String> weeks = GeneratedColumn<String>(
    'weeks',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, emoji, weeks];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'courses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Course> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    } else if (isInserting) {
      context.missing(_emojiMeta);
    }
    if (data.containsKey('weeks')) {
      context.handle(
        _weeksMeta,
        weeks.isAcceptableOrUnknown(data['weeks']!, _weeksMeta),
      );
    } else if (isInserting) {
      context.missing(_weeksMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Course map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Course(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      )!,
      weeks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weeks'],
      )!,
    );
  }

  @override
  $CoursesTable createAlias(String alias) {
    return $CoursesTable(attachedDatabase, alias);
  }
}

class Course extends DataClass implements Insertable<Course> {
  final int id;
  final String name;
  final String emoji;

  /// JSON list of weeks, each a list of routine ids.
  final String weeks;
  const Course({
    required this.id,
    required this.name,
    required this.emoji,
    required this.weeks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['emoji'] = Variable<String>(emoji);
    map['weeks'] = Variable<String>(weeks);
    return map;
  }

  CoursesCompanion toCompanion(bool nullToAbsent) {
    return CoursesCompanion(
      id: Value(id),
      name: Value(name),
      emoji: Value(emoji),
      weeks: Value(weeks),
    );
  }

  factory Course.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Course(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      emoji: serializer.fromJson<String>(json['emoji']),
      weeks: serializer.fromJson<String>(json['weeks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'emoji': serializer.toJson<String>(emoji),
      'weeks': serializer.toJson<String>(weeks),
    };
  }

  Course copyWith({int? id, String? name, String? emoji, String? weeks}) =>
      Course(
        id: id ?? this.id,
        name: name ?? this.name,
        emoji: emoji ?? this.emoji,
        weeks: weeks ?? this.weeks,
      );
  Course copyWithCompanion(CoursesCompanion data) {
    return Course(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      weeks: data.weeks.present ? data.weeks.value : this.weeks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Course(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('weeks: $weeks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, emoji, weeks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Course &&
          other.id == this.id &&
          other.name == this.name &&
          other.emoji == this.emoji &&
          other.weeks == this.weeks);
}

class CoursesCompanion extends UpdateCompanion<Course> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> emoji;
  final Value<String> weeks;
  const CoursesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.emoji = const Value.absent(),
    this.weeks = const Value.absent(),
  });
  CoursesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String emoji,
    required String weeks,
  }) : name = Value(name),
       emoji = Value(emoji),
       weeks = Value(weeks);
  static Insertable<Course> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? emoji,
    Expression<String>? weeks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (emoji != null) 'emoji': emoji,
      if (weeks != null) 'weeks': weeks,
    });
  }

  CoursesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? emoji,
    Value<String>? weeks,
  }) {
    return CoursesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      weeks: weeks ?? this.weeks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (weeks.present) {
      map['weeks'] = Variable<String>(weeks.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CoursesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('weeks: $weeks')
          ..write(')'))
        .toString();
  }
}

class $CourseProgressTable extends CourseProgress
    with TableInfo<$CourseProgressTable, Enrolment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _courseKeyMeta = const VerificationMeta(
    'courseKey',
  );
  @override
  late final GeneratedColumn<String> courseKey = GeneratedColumn<String>(
    'course_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextDayMeta = const VerificationMeta(
    'nextDay',
  );
  @override
  late final GeneratedColumn<int> nextDay = GeneratedColumn<int>(
    'next_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [courseKey, nextDay];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<Enrolment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('course_key')) {
      context.handle(
        _courseKeyMeta,
        courseKey.isAcceptableOrUnknown(data['course_key']!, _courseKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_courseKeyMeta);
    }
    if (data.containsKey('next_day')) {
      context.handle(
        _nextDayMeta,
        nextDay.isAcceptableOrUnknown(data['next_day']!, _nextDayMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {courseKey};
  @override
  Enrolment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Enrolment(
      courseKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_key'],
      )!,
      nextDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_day'],
      )!,
    );
  }

  @override
  $CourseProgressTable createAlias(String alias) {
    return $CourseProgressTable(attachedDatabase, alias);
  }
}

class Enrolment extends DataClass implements Insertable<Enrolment> {
  final String courseKey;

  /// Counts workouts from the start of the course, from 0.
  final int nextDay;
  const Enrolment({required this.courseKey, required this.nextDay});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['course_key'] = Variable<String>(courseKey);
    map['next_day'] = Variable<int>(nextDay);
    return map;
  }

  CourseProgressCompanion toCompanion(bool nullToAbsent) {
    return CourseProgressCompanion(
      courseKey: Value(courseKey),
      nextDay: Value(nextDay),
    );
  }

  factory Enrolment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Enrolment(
      courseKey: serializer.fromJson<String>(json['courseKey']),
      nextDay: serializer.fromJson<int>(json['nextDay']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'courseKey': serializer.toJson<String>(courseKey),
      'nextDay': serializer.toJson<int>(nextDay),
    };
  }

  Enrolment copyWith({String? courseKey, int? nextDay}) => Enrolment(
    courseKey: courseKey ?? this.courseKey,
    nextDay: nextDay ?? this.nextDay,
  );
  Enrolment copyWithCompanion(CourseProgressCompanion data) {
    return Enrolment(
      courseKey: data.courseKey.present ? data.courseKey.value : this.courseKey,
      nextDay: data.nextDay.present ? data.nextDay.value : this.nextDay,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Enrolment(')
          ..write('courseKey: $courseKey, ')
          ..write('nextDay: $nextDay')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(courseKey, nextDay);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Enrolment &&
          other.courseKey == this.courseKey &&
          other.nextDay == this.nextDay);
}

class CourseProgressCompanion extends UpdateCompanion<Enrolment> {
  final Value<String> courseKey;
  final Value<int> nextDay;
  final Value<int> rowid;
  const CourseProgressCompanion({
    this.courseKey = const Value.absent(),
    this.nextDay = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CourseProgressCompanion.insert({
    required String courseKey,
    this.nextDay = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : courseKey = Value(courseKey);
  static Insertable<Enrolment> custom({
    Expression<String>? courseKey,
    Expression<int>? nextDay,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (courseKey != null) 'course_key': courseKey,
      if (nextDay != null) 'next_day': nextDay,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CourseProgressCompanion copyWith({
    Value<String>? courseKey,
    Value<int>? nextDay,
    Value<int>? rowid,
  }) {
    return CourseProgressCompanion(
      courseKey: courseKey ?? this.courseKey,
      nextDay: nextDay ?? this.nextDay,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (courseKey.present) {
      map['course_key'] = Variable<String>(courseKey.value);
    }
    if (nextDay.present) {
      map['next_day'] = Variable<int>(nextDay.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseProgressCompanion(')
          ..write('courseKey: $courseKey, ')
          ..write('nextDay: $nextDay, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BadgesTable extends Badges with TableInfo<$BadgesTable, BadgeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BadgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _earnedAtMeta = const VerificationMeta(
    'earnedAt',
  );
  @override
  late final GeneratedColumn<DateTime> earnedAt = GeneratedColumn<DateTime>(
    'earned_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, earnedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'badges';
  @override
  VerificationContext validateIntegrity(
    Insertable<BadgeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('earned_at')) {
      context.handle(
        _earnedAtMeta,
        earnedAt.isAcceptableOrUnknown(data['earned_at']!, _earnedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_earnedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  BadgeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BadgeRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      earnedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}earned_at'],
      )!,
    );
  }

  @override
  $BadgesTable createAlias(String alias) {
    return $BadgesTable(attachedDatabase, alias);
  }
}

class BadgeRow extends DataClass implements Insertable<BadgeRow> {
  final String key;
  final DateTime earnedAt;
  const BadgeRow({required this.key, required this.earnedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['earned_at'] = Variable<DateTime>(earnedAt);
    return map;
  }

  BadgesCompanion toCompanion(bool nullToAbsent) {
    return BadgesCompanion(key: Value(key), earnedAt: Value(earnedAt));
  }

  factory BadgeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BadgeRow(
      key: serializer.fromJson<String>(json['key']),
      earnedAt: serializer.fromJson<DateTime>(json['earnedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'earnedAt': serializer.toJson<DateTime>(earnedAt),
    };
  }

  BadgeRow copyWith({String? key, DateTime? earnedAt}) =>
      BadgeRow(key: key ?? this.key, earnedAt: earnedAt ?? this.earnedAt);
  BadgeRow copyWithCompanion(BadgesCompanion data) {
    return BadgeRow(
      key: data.key.present ? data.key.value : this.key,
      earnedAt: data.earnedAt.present ? data.earnedAt.value : this.earnedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BadgeRow(')
          ..write('key: $key, ')
          ..write('earnedAt: $earnedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, earnedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BadgeRow &&
          other.key == this.key &&
          other.earnedAt == this.earnedAt);
}

class BadgesCompanion extends UpdateCompanion<BadgeRow> {
  final Value<String> key;
  final Value<DateTime> earnedAt;
  final Value<int> rowid;
  const BadgesCompanion({
    this.key = const Value.absent(),
    this.earnedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BadgesCompanion.insert({
    required String key,
    required DateTime earnedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       earnedAt = Value(earnedAt);
  static Insertable<BadgeRow> custom({
    Expression<String>? key,
    Expression<DateTime>? earnedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (earnedAt != null) 'earned_at': earnedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BadgesCompanion copyWith({
    Value<String>? key,
    Value<DateTime>? earnedAt,
    Value<int>? rowid,
  }) {
    return BadgesCompanion(
      key: key ?? this.key,
      earnedAt: earnedAt ?? this.earnedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (earnedAt.present) {
      map['earned_at'] = Variable<DateTime>(earnedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BadgesCompanion(')
          ..write('key: $key, ')
          ..write('earnedAt: $earnedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $RoutesTable routes = $RoutesTable(this);
  late final $DayMarksTable dayMarks = $DayMarksTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $RoutinesTable routines = $RoutinesTable(this);
  late final $RoutineRunsTable routineRuns = $RoutineRunsTable(this);
  late final $CoursesTable courses = $CoursesTable(this);
  late final $CourseProgressTable courseProgress = $CourseProgressTable(this);
  late final $BadgesTable badges = $BadgesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    sessions,
    routes,
    dayMarks,
    settings,
    routines,
    routineRuns,
    courses,
    courseProgress,
    badges,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('day_marks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_runs', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_runs', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  Value<int> id,
  required ProfileKind kind,
  Value<String?> name,
  required Tracking tracking,
  Value<String?> emoji,
  Value<int?> goal,
  Value<int> weeklyOff,
  required int accent,
  required int daysPerWeek,
  Value<int> sortOrder,
  Value<int?> attendanceTarget,
  Value<int?> reminderAt,
  Value<int> reminderDays,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<int> id,
  Value<ProfileKind> kind,
  Value<String?> name,
  Value<Tracking> tracking,
  Value<String?> emoji,
  Value<int?> goal,
  Value<int> weeklyOff,
  Value<int> accent,
  Value<int> daysPerWeek,
  Value<int> sortOrder,
  Value<int?> attendanceTarget,
  Value<int?> reminderAt,
  Value<int> reminderDays,
});

final class $$ProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $ProfilesTable, Profile> {
  $$ProfilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: 'profiles__id__sessions__profile_id',
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DayMarksTable, List<DayMark>> _dayMarksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.dayMarks,
    aliasName: 'profiles__id__day_marks__profile_id',
  );

  $$DayMarksTableProcessedTableManager get dayMarksRefs {
    final manager = $$DayMarksTableTableManager(
      $_db,
      $_db.dayMarks,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dayMarksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SettingsTable, List<AppSettings>>
  _settingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.settings,
    aliasName: 'profiles__id__settings__active_profile_id',
  );

  $$SettingsTableProcessedTableManager get settingsRefs {
    final manager = $$SettingsTableTableManager(
      $_db,
      $_db.settings,
    ).filter((f) => f.activeProfileId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_settingsRefsTable($_db));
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
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ProfileKind, ProfileKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Tracking, Tracking, String> get tracking =>
      $composableBuilder(
        column: $table.tracking,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyOff => $composableBuilder(
    column: $table.weeklyOff,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accent => $composableBuilder(
    column: $table.accent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attendanceTarget => $composableBuilder(
    column: $table.attendanceTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderDays => $composableBuilder(
    column: $table.reminderDays,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dayMarksRefs(
    Expression<bool> Function($$DayMarksTableFilterComposer f) f,
  ) {
    final $$DayMarksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayMarks,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayMarksTableFilterComposer(
            $db: $db,
            $table: $db.dayMarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> settingsRefs(
    Expression<bool> Function($$SettingsTableFilterComposer f) f,
  ) {
    final $$SettingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.settings,
      getReferencedColumn: (t) => t.activeProfileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SettingsTableFilterComposer(
            $db: $db,
            $table: $db.settings,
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
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tracking => $composableBuilder(
    column: $table.tracking,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyOff => $composableBuilder(
    column: $table.weeklyOff,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accent => $composableBuilder(
    column: $table.accent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attendanceTarget => $composableBuilder(
    column: $table.attendanceTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderDays => $composableBuilder(
    column: $table.reminderDays,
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ProfileKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Tracking, String> get tracking =>
      $composableBuilder(column: $table.tracking, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<int> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<int> get weeklyOff =>
      $composableBuilder(column: $table.weeklyOff, builder: (column) => column);

  GeneratedColumn<int> get accent =>
      $composableBuilder(column: $table.accent, builder: (column) => column);

  GeneratedColumn<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get attendanceTarget => $composableBuilder(
    column: $table.attendanceTarget,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderDays => $composableBuilder(
    column: $table.reminderDays,
    builder: (column) => column,
  );

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dayMarksRefs<T extends Object>(
    Expression<T> Function($$DayMarksTableAnnotationComposer a) f,
  ) {
    final $$DayMarksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dayMarks,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DayMarksTableAnnotationComposer(
            $db: $db,
            $table: $db.dayMarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> settingsRefs<T extends Object>(
    Expression<T> Function($$SettingsTableAnnotationComposer a) f,
  ) {
    final $$SettingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.settings,
      getReferencedColumn: (t) => t.activeProfileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SettingsTableAnnotationComposer(
            $db: $db,
            $table: $db.settings,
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
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, $$ProfilesTableReferences),
          Profile,
          PrefetchHooks Function({
            bool sessionsRefs,
            bool dayMarksRefs,
            bool settingsRefs,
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
                Value<int> id = const Value.absent(),
                Value<ProfileKind> kind = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<Tracking> tracking = const Value.absent(),
                Value<String?> emoji = const Value.absent(),
                Value<int?> goal = const Value.absent(),
                Value<int> weeklyOff = const Value.absent(),
                Value<int> accent = const Value.absent(),
                Value<int> daysPerWeek = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int?> attendanceTarget = const Value.absent(),
                Value<int?> reminderAt = const Value.absent(),
                Value<int> reminderDays = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                kind: kind,
                name: name,
                tracking: tracking,
                emoji: emoji,
                goal: goal,
                weeklyOff: weeklyOff,
                accent: accent,
                daysPerWeek: daysPerWeek,
                sortOrder: sortOrder,
                attendanceTarget: attendanceTarget,
                reminderAt: reminderAt,
                reminderDays: reminderDays,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required ProfileKind kind,
                Value<String?> name = const Value.absent(),
                required Tracking tracking,
                Value<String?> emoji = const Value.absent(),
                Value<int?> goal = const Value.absent(),
                Value<int> weeklyOff = const Value.absent(),
                required int accent,
                required int daysPerWeek,
                Value<int> sortOrder = const Value.absent(),
                Value<int?> attendanceTarget = const Value.absent(),
                Value<int?> reminderAt = const Value.absent(),
                Value<int> reminderDays = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                kind: kind,
                name: name,
                tracking: tracking,
                emoji: emoji,
                goal: goal,
                weeklyOff: weeklyOff,
                accent: accent,
                daysPerWeek: daysPerWeek,
                sortOrder: sortOrder,
                attendanceTarget: attendanceTarget,
                reminderAt: reminderAt,
                reminderDays: reminderDays,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, Profile>(table),
                  $$ProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionsRefs = false,
                dayMarksRefs = false,
                settingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionsRefs) db.sessions,
                    if (dayMarksRefs) db.dayMarks,
                    if (settingsRefs) db.settings,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          Session,
                          $SessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (dayMarksRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          DayMark,
                          $DayMarksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._dayMarksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).dayMarksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (settingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          AppSettings,
                          $SettingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._settingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).settingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'active_profile_id',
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
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, $$ProfilesTableReferences),
      Profile,
      PrefetchHooks Function({
        bool sessionsRefs,
        bool dayMarksRefs,
        bool settingsRefs,
      })
    >;
typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  Value<int> id,
  required int profileId,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<DateTime?> pausedAt,
  Value<int> pausedSeconds,
  Value<int?> count,
  Value<Sport?> sport,
  Value<MatchResult?> result,
  Value<int?> ourScore,
  Value<int?> theirScore,
  Value<int?> steps,
  Value<double?> metres,
  Value<bool> metresEstimated,
  Value<int?> bestKmSeconds,
  Value<int?> best5kSeconds,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<int> id,
  Value<int> profileId,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<DateTime?> pausedAt,
  Value<int> pausedSeconds,
  Value<int?> count,
  Value<Sport?> sport,
  Value<MatchResult?> result,
  Value<int?> ourScore,
  Value<int?> theirScore,
  Value<int?> steps,
  Value<double?> metres,
  Value<bool> metresEstimated,
  Value<int?> bestKmSeconds,
  Value<int?> best5kSeconds,
});

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('sessions__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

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

  static MultiTypedResultKey<$RoutesTable, List<Route>> _routesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.routes,
    aliasName: 'sessions__id__routes__session_id',
  );

  $$RoutesTableProcessedTableManager get routesRefs {
    final manager = $$RoutesTableTableManager(
      $_db,
      $_db.routes,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_routesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoutineRunsTable, List<RoutineRun>>
  _routineRunsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineRuns,
    aliasName: 'sessions__id__routine_runs__jog_session_id',
  );

  $$RoutineRunsTableProcessedTableManager get routineRunsRefs {
    final manager = $$RoutineRunsTableTableManager(
      $_db,
      $_db.routineRuns,
    ).filter((f) => f.jogSessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_routineRunsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pausedSeconds => $composableBuilder(
    column: $table.pausedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Sport?, Sport, String> get sport =>
      $composableBuilder(
        column: $table.sport,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<MatchResult?, MatchResult, String>
  get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get ourScore => $composableBuilder(
    column: $table.ourScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get theirScore => $composableBuilder(
    column: $table.theirScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get metres => $composableBuilder(
    column: $table.metres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get metresEstimated => $composableBuilder(
    column: $table.metresEstimated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bestKmSeconds => $composableBuilder(
    column: $table.bestKmSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get best5kSeconds => $composableBuilder(
    column: $table.best5kSeconds,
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

  Expression<bool> routesRefs(
    Expression<bool> Function($$RoutesTableFilterComposer f) f,
  ) {
    final $$RoutesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableFilterComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> routineRunsRefs(
    Expression<bool> Function($$RoutineRunsTableFilterComposer f) f,
  ) {
    final $$RoutineRunsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineRuns,
      getReferencedColumn: (t) => t.jogSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineRunsTableFilterComposer(
            $db: $db,
            $table: $db.routineRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pausedSeconds => $composableBuilder(
    column: $table.pausedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sport => $composableBuilder(
    column: $table.sport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ourScore => $composableBuilder(
    column: $table.ourScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get theirScore => $composableBuilder(
    column: $table.theirScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get metres => $composableBuilder(
    column: $table.metres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get metresEstimated => $composableBuilder(
    column: $table.metresEstimated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bestKmSeconds => $composableBuilder(
    column: $table.bestKmSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get best5kSeconds => $composableBuilder(
    column: $table.best5kSeconds,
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

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get pausedAt =>
      $composableBuilder(column: $table.pausedAt, builder: (column) => column);

  GeneratedColumn<int> get pausedSeconds => $composableBuilder(
    column: $table.pausedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Sport?, String> get sport =>
      $composableBuilder(column: $table.sport, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MatchResult?, String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<int> get ourScore =>
      $composableBuilder(column: $table.ourScore, builder: (column) => column);

  GeneratedColumn<int> get theirScore => $composableBuilder(
    column: $table.theirScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<double> get metres =>
      $composableBuilder(column: $table.metres, builder: (column) => column);

  GeneratedColumn<bool> get metresEstimated => $composableBuilder(
    column: $table.metresEstimated,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bestKmSeconds => $composableBuilder(
    column: $table.bestKmSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get best5kSeconds => $composableBuilder(
    column: $table.best5kSeconds,
    builder: (column) => column,
  );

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

  Expression<T> routesRefs<T extends Object>(
    Expression<T> Function($$RoutesTableAnnotationComposer a) f,
  ) {
    final $$RoutesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutesTableAnnotationComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> routineRunsRefs<T extends Object>(
    Expression<T> Function($$RoutineRunsTableAnnotationComposer a) f,
  ) {
    final $$RoutineRunsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineRuns,
      getReferencedColumn: (t) => t.jogSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineRunsTableAnnotationComposer(
            $db: $db,
            $table: $db.routineRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({
            bool profileId,
            bool routesRefs,
            bool routineRunsRefs,
          })
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<int> pausedSeconds = const Value.absent(),
                Value<int?> count = const Value.absent(),
                Value<Sport?> sport = const Value.absent(),
                Value<MatchResult?> result = const Value.absent(),
                Value<int?> ourScore = const Value.absent(),
                Value<int?> theirScore = const Value.absent(),
                Value<int?> steps = const Value.absent(),
                Value<double?> metres = const Value.absent(),
                Value<bool> metresEstimated = const Value.absent(),
                Value<int?> bestKmSeconds = const Value.absent(),
                Value<int?> best5kSeconds = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                profileId: profileId,
                startedAt: startedAt,
                endedAt: endedAt,
                pausedAt: pausedAt,
                pausedSeconds: pausedSeconds,
                count: count,
                sport: sport,
                result: result,
                ourScore: ourScore,
                theirScore: theirScore,
                steps: steps,
                metres: metres,
                metresEstimated: metresEstimated,
                bestKmSeconds: bestKmSeconds,
                best5kSeconds: best5kSeconds,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int profileId,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<int> pausedSeconds = const Value.absent(),
                Value<int?> count = const Value.absent(),
                Value<Sport?> sport = const Value.absent(),
                Value<MatchResult?> result = const Value.absent(),
                Value<int?> ourScore = const Value.absent(),
                Value<int?> theirScore = const Value.absent(),
                Value<int?> steps = const Value.absent(),
                Value<double?> metres = const Value.absent(),
                Value<bool> metresEstimated = const Value.absent(),
                Value<int?> bestKmSeconds = const Value.absent(),
                Value<int?> best5kSeconds = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                profileId: profileId,
                startedAt: startedAt,
                endedAt: endedAt,
                pausedAt: pausedAt,
                pausedSeconds: pausedSeconds,
                count: count,
                sport: sport,
                result: result,
                ourScore: ourScore,
                theirScore: theirScore,
                steps: steps,
                metres: metres,
                metresEstimated: metresEstimated,
                bestKmSeconds: bestKmSeconds,
                best5kSeconds: best5kSeconds,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, Session>(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profileId = false,
                routesRefs = false,
                routineRunsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (routesRefs) db.routes,
                    if (routineRunsRefs) db.routineRuns,
                  ],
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
                            referencedTable: $$SessionsTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$SessionsTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (routesRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          Route,
                          $RoutesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._routesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).routesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (routineRunsRefs)
                        await $_getPrefetchedDataByColumns<
                          Session,
                          $SessionsTable,
                          RoutineRun,
                          $RoutineRunsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._routineRunsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).routineRunsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'jog_session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({
        bool profileId,
        bool routesRefs,
        bool routineRunsRefs,
      })
    >;
typedef $$RoutesTableCreateCompanionBuilder = RoutesCompanion Function({
  Value<int> sessionId,
  required String points,
});
typedef $$RoutesTableUpdateCompanionBuilder = RoutesCompanion Function({
  Value<int> sessionId,
  Value<String> points,
});

final class $$RoutesTableReferences
    extends BaseReferences<_$AppDatabase, $RoutesTable, Route> {
  $$RoutesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('routes__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RoutesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get points => $composableBuilder(
    column: $table.points,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get points => $composableBuilder(
    column: $table.points,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get points =>
      $composableBuilder(column: $table.points, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutesTable,
          Route,
          $$RoutesTableFilterComposer,
          $$RoutesTableOrderingComposer,
          $$RoutesTableAnnotationComposer,
          $$RoutesTableCreateCompanionBuilder,
          $$RoutesTableUpdateCompanionBuilder,
          (Route, $$RoutesTableReferences),
          Route,
          PrefetchHooks Function({bool sessionId})
        > {
  $$RoutesTableTableManager(_$AppDatabase db, $RoutesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> sessionId = const Value.absent(),
            Value<String> points = const Value.absent(),
          }) => RoutesCompanion(sessionId: sessionId, points: points),
          createCompanionCallback: ({
            Value<int> sessionId = const Value.absent(),
            required String points,
          }) => RoutesCompanion.insert(sessionId: sessionId, points: points),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoutesTable, Route>(table),
                  $$RoutesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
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
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $$RoutesTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$RoutesTableReferences
                            ._sessionIdTable(db)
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

typedef $$RoutesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutesTable,
      Route,
      $$RoutesTableFilterComposer,
      $$RoutesTableOrderingComposer,
      $$RoutesTableAnnotationComposer,
      $$RoutesTableCreateCompanionBuilder,
      $$RoutesTableUpdateCompanionBuilder,
      (Route, $$RoutesTableReferences),
      Route,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$DayMarksTableCreateCompanionBuilder = DayMarksCompanion Function({
  required int profileId,
  required String day,
  required DayType type,
  Value<int> rowid,
});
typedef $$DayMarksTableUpdateCompanionBuilder = DayMarksCompanion Function({
  Value<int> profileId,
  Value<String> day,
  Value<DayType> type,
  Value<int> rowid,
});

final class $$DayMarksTableReferences
    extends BaseReferences<_$AppDatabase, $DayMarksTable, DayMark> {
  $$DayMarksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('day_marks__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<int>('profile_id')!;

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

class $$DayMarksTableFilterComposer
    extends Composer<_$AppDatabase, $DayMarksTable> {
  $$DayMarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DayType, DayType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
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

class $$DayMarksTableOrderingComposer
    extends Composer<_$AppDatabase, $DayMarksTable> {
  $$DayMarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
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

class $$DayMarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $DayMarksTable> {
  $$DayMarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DayType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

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

class $$DayMarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DayMarksTable,
          DayMark,
          $$DayMarksTableFilterComposer,
          $$DayMarksTableOrderingComposer,
          $$DayMarksTableAnnotationComposer,
          $$DayMarksTableCreateCompanionBuilder,
          $$DayMarksTableUpdateCompanionBuilder,
          (DayMark, $$DayMarksTableReferences),
          DayMark,
          PrefetchHooks Function({bool profileId})
        > {
  $$DayMarksTableTableManager(_$AppDatabase db, $DayMarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DayMarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DayMarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DayMarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> profileId = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<DayType> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DayMarksCompanion(
                profileId: profileId,
                day: day,
                type: type,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int profileId,
                required String day,
                required DayType type,
                Value<int> rowid = const Value.absent(),
              }) => DayMarksCompanion.insert(
                profileId: profileId,
                day: day,
                type: type,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DayMarksTable, DayMark>(table),
                  $$DayMarksTableReferences(db, table, e),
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
                        referencedTable: $$DayMarksTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$DayMarksTableReferences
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

typedef $$DayMarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DayMarksTable,
      DayMark,
      $$DayMarksTableFilterComposer,
      $$DayMarksTableOrderingComposer,
      $$DayMarksTableAnnotationComposer,
      $$DayMarksTableCreateCompanionBuilder,
      $$DayMarksTableUpdateCompanionBuilder,
      (DayMark, $$DayMarksTableReferences),
      DayMark,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  required int activeProfileId,
  Value<bool> miles,
  Value<double?> weightKg,
  Value<double?> strideMetres,
  Value<bool> autoPause,
  Value<bool> voice,
  Value<bool> healthSync,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<int> activeProfileId,
  Value<bool> miles,
  Value<double?> weightKg,
  Value<double?> strideMetres,
  Value<bool> autoPause,
  Value<bool> voice,
  Value<bool> healthSync,
});

final class $$SettingsTableReferences
    extends BaseReferences<_$AppDatabase, $SettingsTable, AppSettings> {
  $$SettingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _activeProfileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('settings__active_profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get activeProfileId {
    final $_column = $_itemColumn<int>('active_profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_activeProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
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

  ColumnFilters<bool> get miles => $composableBuilder(
    column: $table.miles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get strideMetres => $composableBuilder(
    column: $table.strideMetres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoPause => $composableBuilder(
    column: $table.autoPause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get healthSync => $composableBuilder(
    column: $table.healthSync,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get activeProfileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activeProfileId,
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

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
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

  ColumnOrderings<bool> get miles => $composableBuilder(
    column: $table.miles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get strideMetres => $composableBuilder(
    column: $table.strideMetres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoPause => $composableBuilder(
    column: $table.autoPause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get healthSync => $composableBuilder(
    column: $table.healthSync,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get activeProfileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activeProfileId,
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

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get miles =>
      $composableBuilder(column: $table.miles, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get strideMetres => $composableBuilder(
    column: $table.strideMetres,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoPause =>
      $composableBuilder(column: $table.autoPause, builder: (column) => column);

  GeneratedColumn<bool> get voice =>
      $composableBuilder(column: $table.voice, builder: (column) => column);

  GeneratedColumn<bool> get healthSync => $composableBuilder(
    column: $table.healthSync,
    builder: (column) => column,
  );

  $$ProfilesTableAnnotationComposer get activeProfileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activeProfileId,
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

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          AppSettings,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (AppSettings, $$SettingsTableReferences),
          AppSettings,
          PrefetchHooks Function({bool activeProfileId})
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> activeProfileId = const Value.absent(),
                Value<bool> miles = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> strideMetres = const Value.absent(),
                Value<bool> autoPause = const Value.absent(),
                Value<bool> voice = const Value.absent(),
                Value<bool> healthSync = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                activeProfileId: activeProfileId,
                miles: miles,
                weightKg: weightKg,
                strideMetres: strideMetres,
                autoPause: autoPause,
                voice: voice,
                healthSync: healthSync,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int activeProfileId,
                Value<bool> miles = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> strideMetres = const Value.absent(),
                Value<bool> autoPause = const Value.absent(),
                Value<bool> voice = const Value.absent(),
                Value<bool> healthSync = const Value.absent(),
              }) => SettingsCompanion.insert(
                id: id,
                activeProfileId: activeProfileId,
                miles: miles,
                weightKg: weightKg,
                strideMetres: strideMetres,
                autoPause: autoPause,
                voice: voice,
                healthSync: healthSync,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, AppSettings>(table),
                  $$SettingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activeProfileId = false}) {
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
                    if (activeProfileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.activeProfileId,
                        referencedTable: $$SettingsTableReferences
                            ._activeProfileIdTable(db),
                        referencedColumn: $$SettingsTableReferences
                            ._activeProfileIdTable(db)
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

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      AppSettings,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (AppSettings, $$SettingsTableReferences),
      AppSettings,
      PrefetchHooks Function({bool activeProfileId})
    >;
typedef $$RoutinesTableCreateCompanionBuilder = RoutinesCompanion Function({
  Value<int> id,
  required String name,
  required String emoji,
  required String blocks,
});
typedef $$RoutinesTableUpdateCompanionBuilder = RoutinesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> emoji,
  Value<String> blocks,
});

final class $$RoutinesTableReferences
    extends BaseReferences<_$AppDatabase, $RoutinesTable, Routine> {
  $$RoutinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoutineRunsTable, List<RoutineRun>>
  _routineRunsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineRuns,
    aliasName: 'routines__id__routine_runs__routine_id',
  );

  $$RoutineRunsTableProcessedTableManager get routineRunsRefs {
    final manager = $$RoutineRunsTableTableManager(
      $_db,
      $_db.routineRuns,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_routineRunsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoutinesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blocks => $composableBuilder(
    column: $table.blocks,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> routineRunsRefs(
    Expression<bool> Function($$RoutineRunsTableFilterComposer f) f,
  ) {
    final $$RoutineRunsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineRuns,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineRunsTableFilterComposer(
            $db: $db,
            $table: $db.routineRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blocks => $composableBuilder(
    column: $table.blocks,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoutinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get blocks =>
      $composableBuilder(column: $table.blocks, builder: (column) => column);

  Expression<T> routineRunsRefs<T extends Object>(
    Expression<T> Function($$RoutineRunsTableAnnotationComposer a) f,
  ) {
    final $$RoutineRunsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineRuns,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineRunsTableAnnotationComposer(
            $db: $db,
            $table: $db.routineRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutinesTable,
          Routine,
          $$RoutinesTableFilterComposer,
          $$RoutinesTableOrderingComposer,
          $$RoutinesTableAnnotationComposer,
          $$RoutinesTableCreateCompanionBuilder,
          $$RoutinesTableUpdateCompanionBuilder,
          (Routine, $$RoutinesTableReferences),
          Routine,
          PrefetchHooks Function({bool routineRunsRefs})
        > {
  $$RoutinesTableTableManager(_$AppDatabase db, $RoutinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> emoji = const Value.absent(),
                Value<String> blocks = const Value.absent(),
              }) => RoutinesCompanion(
                id: id,
                name: name,
                emoji: emoji,
                blocks: blocks,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String emoji,
                required String blocks,
              }) => RoutinesCompanion.insert(
                id: id,
                name: name,
                emoji: emoji,
                blocks: blocks,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoutinesTable, Routine>(table),
                  $$RoutinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineRunsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (routineRunsRefs) db.routineRuns],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (routineRunsRefs)
                    await $_getPrefetchedDataByColumns<
                      Routine,
                      $RoutinesTable,
                      RoutineRun,
                      $RoutineRunsTable
                    >(
                      currentTable: table,
                      referencedTable: $$RoutinesTableReferences
                          ._routineRunsRefsTable(db),
                      managerFromTypedResult: (p0) => $$RoutinesTableReferences(
                        db,
                        table,
                        p0,
                      ).routineRunsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'routine_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RoutinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutinesTable,
      Routine,
      $$RoutinesTableFilterComposer,
      $$RoutinesTableOrderingComposer,
      $$RoutinesTableAnnotationComposer,
      $$RoutinesTableCreateCompanionBuilder,
      $$RoutinesTableUpdateCompanionBuilder,
      (Routine, $$RoutinesTableReferences),
      Routine,
      PrefetchHooks Function({bool routineRunsRefs})
    >;
typedef $$RoutineRunsTableCreateCompanionBuilder =
    RoutineRunsCompanion Function({
      Value<int> id,
      Value<int?> routineId,
      Value<String?> courseKey,
      Value<int?> courseDay,
      required String title,
      required String emoji,
      required String steps,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<int> stepIndex,
      required DateTime stepStartedAt,
      Value<int> stepPausedSeconds,
      Value<DateTime?> pausedAt,
      Value<double> stepMetres,
      Value<bool> jogging,
      Value<int> phaseAt,
      Value<int> jogSeconds,
      Value<int?> jogSessionId,
      Value<String> log,
    });
typedef $$RoutineRunsTableUpdateCompanionBuilder =
    RoutineRunsCompanion Function({
      Value<int> id,
      Value<int?> routineId,
      Value<String?> courseKey,
      Value<int?> courseDay,
      Value<String> title,
      Value<String> emoji,
      Value<String> steps,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<int> stepIndex,
      Value<DateTime> stepStartedAt,
      Value<int> stepPausedSeconds,
      Value<DateTime?> pausedAt,
      Value<double> stepMetres,
      Value<bool> jogging,
      Value<int> phaseAt,
      Value<int> jogSeconds,
      Value<int?> jogSessionId,
      Value<String> log,
    });

final class $$RoutineRunsTableReferences
    extends BaseReferences<_$AppDatabase, $RoutineRunsTable, RoutineRun> {
  $$RoutineRunsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoutinesTable _routineIdTable(_$AppDatabase db) =>
      db.routines.createAlias('routine_runs__routine_id__routines__id');

  $$RoutinesTableProcessedTableManager? get routineId {
    final $_column = $_itemColumn<int>('routine_id');
    if ($_column == null) return null;
    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SessionsTable _jogSessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('routine_runs__jog_session_id__sessions__id');

  $$SessionsTableProcessedTableManager? get jogSessionId {
    final $_column = $_itemColumn<int>('jog_session_id');
    if ($_column == null) return null;
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_jogSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RoutineRunsTableFilterComposer
    extends Composer<_$AppDatabase, $RoutineRunsTable> {
  $$RoutineRunsTableFilterComposer({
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

  ColumnFilters<String> get courseKey => $composableBuilder(
    column: $table.courseKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get courseDay => $composableBuilder(
    column: $table.courseDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get stepStartedAt => $composableBuilder(
    column: $table.stepStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepPausedSeconds => $composableBuilder(
    column: $table.stepPausedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stepMetres => $composableBuilder(
    column: $table.stepMetres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get jogging => $composableBuilder(
    column: $table.jogging,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get phaseAt => $composableBuilder(
    column: $table.phaseAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jogSeconds => $composableBuilder(
    column: $table.jogSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get log => $composableBuilder(
    column: $table.log,
    builder: (column) => ColumnFilters(column),
  );

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableFilterComposer get jogSessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jogSessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineRunsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutineRunsTable> {
  $$RoutineRunsTableOrderingComposer({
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

  ColumnOrderings<String> get courseKey => $composableBuilder(
    column: $table.courseKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get courseDay => $composableBuilder(
    column: $table.courseDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get stepStartedAt => $composableBuilder(
    column: $table.stepStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepPausedSeconds => $composableBuilder(
    column: $table.stepPausedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pausedAt => $composableBuilder(
    column: $table.pausedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stepMetres => $composableBuilder(
    column: $table.stepMetres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get jogging => $composableBuilder(
    column: $table.jogging,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get phaseAt => $composableBuilder(
    column: $table.phaseAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jogSeconds => $composableBuilder(
    column: $table.jogSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get log => $composableBuilder(
    column: $table.log,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableOrderingComposer get jogSessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jogSessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineRunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutineRunsTable> {
  $$RoutineRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get courseKey =>
      $composableBuilder(column: $table.courseKey, builder: (column) => column);

  GeneratedColumn<int> get courseDay =>
      $composableBuilder(column: $table.courseDay, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get stepIndex =>
      $composableBuilder(column: $table.stepIndex, builder: (column) => column);

  GeneratedColumn<DateTime> get stepStartedAt => $composableBuilder(
    column: $table.stepStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stepPausedSeconds => $composableBuilder(
    column: $table.stepPausedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pausedAt =>
      $composableBuilder(column: $table.pausedAt, builder: (column) => column);

  GeneratedColumn<double> get stepMetres => $composableBuilder(
    column: $table.stepMetres,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get jogging =>
      $composableBuilder(column: $table.jogging, builder: (column) => column);

  GeneratedColumn<int> get phaseAt =>
      $composableBuilder(column: $table.phaseAt, builder: (column) => column);

  GeneratedColumn<int> get jogSeconds => $composableBuilder(
    column: $table.jogSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get log =>
      $composableBuilder(column: $table.log, builder: (column) => column);

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableAnnotationComposer get jogSessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.jogSessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineRunsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutineRunsTable,
          RoutineRun,
          $$RoutineRunsTableFilterComposer,
          $$RoutineRunsTableOrderingComposer,
          $$RoutineRunsTableAnnotationComposer,
          $$RoutineRunsTableCreateCompanionBuilder,
          $$RoutineRunsTableUpdateCompanionBuilder,
          (RoutineRun, $$RoutineRunsTableReferences),
          RoutineRun,
          PrefetchHooks Function({bool routineId, bool jogSessionId})
        > {
  $$RoutineRunsTableTableManager(_$AppDatabase db, $RoutineRunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutineRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutineRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutineRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> routineId = const Value.absent(),
                Value<String?> courseKey = const Value.absent(),
                Value<int?> courseDay = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> emoji = const Value.absent(),
                Value<String> steps = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<int> stepIndex = const Value.absent(),
                Value<DateTime> stepStartedAt = const Value.absent(),
                Value<int> stepPausedSeconds = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<double> stepMetres = const Value.absent(),
                Value<bool> jogging = const Value.absent(),
                Value<int> phaseAt = const Value.absent(),
                Value<int> jogSeconds = const Value.absent(),
                Value<int?> jogSessionId = const Value.absent(),
                Value<String> log = const Value.absent(),
              }) => RoutineRunsCompanion(
                id: id,
                routineId: routineId,
                courseKey: courseKey,
                courseDay: courseDay,
                title: title,
                emoji: emoji,
                steps: steps,
                startedAt: startedAt,
                endedAt: endedAt,
                stepIndex: stepIndex,
                stepStartedAt: stepStartedAt,
                stepPausedSeconds: stepPausedSeconds,
                pausedAt: pausedAt,
                stepMetres: stepMetres,
                jogging: jogging,
                phaseAt: phaseAt,
                jogSeconds: jogSeconds,
                jogSessionId: jogSessionId,
                log: log,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> routineId = const Value.absent(),
                Value<String?> courseKey = const Value.absent(),
                Value<int?> courseDay = const Value.absent(),
                required String title,
                required String emoji,
                required String steps,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<int> stepIndex = const Value.absent(),
                required DateTime stepStartedAt,
                Value<int> stepPausedSeconds = const Value.absent(),
                Value<DateTime?> pausedAt = const Value.absent(),
                Value<double> stepMetres = const Value.absent(),
                Value<bool> jogging = const Value.absent(),
                Value<int> phaseAt = const Value.absent(),
                Value<int> jogSeconds = const Value.absent(),
                Value<int?> jogSessionId = const Value.absent(),
                Value<String> log = const Value.absent(),
              }) => RoutineRunsCompanion.insert(
                id: id,
                routineId: routineId,
                courseKey: courseKey,
                courseDay: courseDay,
                title: title,
                emoji: emoji,
                steps: steps,
                startedAt: startedAt,
                endedAt: endedAt,
                stepIndex: stepIndex,
                stepStartedAt: stepStartedAt,
                stepPausedSeconds: stepPausedSeconds,
                pausedAt: pausedAt,
                stepMetres: stepMetres,
                jogging: jogging,
                phaseAt: phaseAt,
                jogSeconds: jogSeconds,
                jogSessionId: jogSessionId,
                log: log,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoutineRunsTable, RoutineRun>(table),
                  $$RoutineRunsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineId = false, jogSessionId = false}) {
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
                    if (routineId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.routineId,
                        referencedTable: $$RoutineRunsTableReferences
                            ._routineIdTable(db),
                        referencedColumn: $$RoutineRunsTableReferences
                            ._routineIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (jogSessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.jogSessionId,
                        referencedTable: $$RoutineRunsTableReferences
                            ._jogSessionIdTable(db),
                        referencedColumn: $$RoutineRunsTableReferences
                            ._jogSessionIdTable(db)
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

typedef $$RoutineRunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutineRunsTable,
      RoutineRun,
      $$RoutineRunsTableFilterComposer,
      $$RoutineRunsTableOrderingComposer,
      $$RoutineRunsTableAnnotationComposer,
      $$RoutineRunsTableCreateCompanionBuilder,
      $$RoutineRunsTableUpdateCompanionBuilder,
      (RoutineRun, $$RoutineRunsTableReferences),
      RoutineRun,
      PrefetchHooks Function({bool routineId, bool jogSessionId})
    >;
typedef $$CoursesTableCreateCompanionBuilder = CoursesCompanion Function({
  Value<int> id,
  required String name,
  required String emoji,
  required String weeks,
});
typedef $$CoursesTableUpdateCompanionBuilder = CoursesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> emoji,
  Value<String> weeks,
});

class $$CoursesTableFilterComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weeks => $composableBuilder(
    column: $table.weeks,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CoursesTableOrderingComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weeks => $composableBuilder(
    column: $table.weeks,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CoursesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get weeks =>
      $composableBuilder(column: $table.weeks, builder: (column) => column);
}

class $$CoursesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CoursesTable,
          Course,
          $$CoursesTableFilterComposer,
          $$CoursesTableOrderingComposer,
          $$CoursesTableAnnotationComposer,
          $$CoursesTableCreateCompanionBuilder,
          $$CoursesTableUpdateCompanionBuilder,
          (Course, BaseReferences<_$AppDatabase, $CoursesTable, Course>),
          Course,
          PrefetchHooks Function()
        > {
  $$CoursesTableTableManager(_$AppDatabase db, $CoursesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CoursesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CoursesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CoursesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> emoji = const Value.absent(),
                Value<String> weeks = const Value.absent(),
              }) => CoursesCompanion(
                id: id,
                name: name,
                emoji: emoji,
                weeks: weeks,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String emoji,
                required String weeks,
              }) => CoursesCompanion.insert(
                id: id,
                name: name,
                emoji: emoji,
                weeks: weeks,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CoursesTable, Course>(table),
                  BaseReferences<_$AppDatabase, $CoursesTable, Course>(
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

typedef $$CoursesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CoursesTable,
      Course,
      $$CoursesTableFilterComposer,
      $$CoursesTableOrderingComposer,
      $$CoursesTableAnnotationComposer,
      $$CoursesTableCreateCompanionBuilder,
      $$CoursesTableUpdateCompanionBuilder,
      (Course, BaseReferences<_$AppDatabase, $CoursesTable, Course>),
      Course,
      PrefetchHooks Function()
    >;
typedef $$CourseProgressTableCreateCompanionBuilder =
    CourseProgressCompanion Function({
      required String courseKey,
      Value<int> nextDay,
      Value<int> rowid,
    });
typedef $$CourseProgressTableUpdateCompanionBuilder =
    CourseProgressCompanion Function({
      Value<String> courseKey,
      Value<int> nextDay,
      Value<int> rowid,
    });

class $$CourseProgressTableFilterComposer
    extends Composer<_$AppDatabase, $CourseProgressTable> {
  $$CourseProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get courseKey => $composableBuilder(
    column: $table.courseKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextDay => $composableBuilder(
    column: $table.nextDay,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CourseProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseProgressTable> {
  $$CourseProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get courseKey => $composableBuilder(
    column: $table.courseKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextDay => $composableBuilder(
    column: $table.nextDay,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CourseProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseProgressTable> {
  $$CourseProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get courseKey =>
      $composableBuilder(column: $table.courseKey, builder: (column) => column);

  GeneratedColumn<int> get nextDay =>
      $composableBuilder(column: $table.nextDay, builder: (column) => column);
}

class $$CourseProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseProgressTable,
          Enrolment,
          $$CourseProgressTableFilterComposer,
          $$CourseProgressTableOrderingComposer,
          $$CourseProgressTableAnnotationComposer,
          $$CourseProgressTableCreateCompanionBuilder,
          $$CourseProgressTableUpdateCompanionBuilder,
          (
            Enrolment,
            BaseReferences<_$AppDatabase, $CourseProgressTable, Enrolment>,
          ),
          Enrolment,
          PrefetchHooks Function()
        > {
  $$CourseProgressTableTableManager(
    _$AppDatabase db,
    $CourseProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> courseKey = const Value.absent(),
                Value<int> nextDay = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseProgressCompanion(
                courseKey: courseKey,
                nextDay: nextDay,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String courseKey,
                Value<int> nextDay = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseProgressCompanion.insert(
                courseKey: courseKey,
                nextDay: nextDay,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseProgressTable, Enrolment>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CourseProgressTable,
                    Enrolment
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CourseProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseProgressTable,
      Enrolment,
      $$CourseProgressTableFilterComposer,
      $$CourseProgressTableOrderingComposer,
      $$CourseProgressTableAnnotationComposer,
      $$CourseProgressTableCreateCompanionBuilder,
      $$CourseProgressTableUpdateCompanionBuilder,
      (
        Enrolment,
        BaseReferences<_$AppDatabase, $CourseProgressTable, Enrolment>,
      ),
      Enrolment,
      PrefetchHooks Function()
    >;
typedef $$BadgesTableCreateCompanionBuilder = BadgesCompanion Function({
  required String key,
  required DateTime earnedAt,
  Value<int> rowid,
});
typedef $$BadgesTableUpdateCompanionBuilder = BadgesCompanion Function({
  Value<String> key,
  Value<DateTime> earnedAt,
  Value<int> rowid,
});

class $$BadgesTableFilterComposer
    extends Composer<_$AppDatabase, $BadgesTable> {
  $$BadgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get earnedAt => $composableBuilder(
    column: $table.earnedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BadgesTableOrderingComposer
    extends Composer<_$AppDatabase, $BadgesTable> {
  $$BadgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get earnedAt => $composableBuilder(
    column: $table.earnedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BadgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BadgesTable> {
  $$BadgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<DateTime> get earnedAt =>
      $composableBuilder(column: $table.earnedAt, builder: (column) => column);
}

class $$BadgesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BadgesTable,
          BadgeRow,
          $$BadgesTableFilterComposer,
          $$BadgesTableOrderingComposer,
          $$BadgesTableAnnotationComposer,
          $$BadgesTableCreateCompanionBuilder,
          $$BadgesTableUpdateCompanionBuilder,
          (BadgeRow, BaseReferences<_$AppDatabase, $BadgesTable, BadgeRow>),
          BadgeRow,
          PrefetchHooks Function()
        > {
  $$BadgesTableTableManager(_$AppDatabase db, $BadgesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BadgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BadgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BadgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<DateTime> earnedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => BadgesCompanion(key: key, earnedAt: earnedAt, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required DateTime earnedAt,
                Value<int> rowid = const Value.absent(),
              }) => BadgesCompanion.insert(
                key: key,
                earnedAt: earnedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BadgesTable, BadgeRow>(table),
                  BaseReferences<_$AppDatabase, $BadgesTable, BadgeRow>(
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

typedef $$BadgesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BadgesTable,
      BadgeRow,
      $$BadgesTableFilterComposer,
      $$BadgesTableOrderingComposer,
      $$BadgesTableAnnotationComposer,
      $$BadgesTableCreateCompanionBuilder,
      $$BadgesTableUpdateCompanionBuilder,
      (BadgeRow, BaseReferences<_$AppDatabase, $BadgesTable, BadgeRow>),
      BadgeRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$RoutesTableTableManager get routes =>
      $$RoutesTableTableManager(_db, _db.routes);
  $$DayMarksTableTableManager get dayMarks =>
      $$DayMarksTableTableManager(_db, _db.dayMarks);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$RoutinesTableTableManager get routines =>
      $$RoutinesTableTableManager(_db, _db.routines);
  $$RoutineRunsTableTableManager get routineRuns =>
      $$RoutineRunsTableTableManager(_db, _db.routineRuns);
  $$CoursesTableTableManager get courses =>
      $$CoursesTableTableManager(_db, _db.courses);
  $$CourseProgressTableTableManager get courseProgress =>
      $$CourseProgressTableTableManager(_db, _db.courseProgress);
  $$BadgesTableTableManager get badges =>
      $$BadgesTableTableManager(_db, _db.badges);
}
