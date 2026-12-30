import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../plan/routine.dart';
import '../theme/palettes.dart';
import '../tracking/motion_log.dart';

part 'database.g.dart';

enum ProfileKind { jogging, cycling, sports, office, custom }

enum Tracking { steps, timer, checkIn, counter }

enum Sport {
  football,
  cricket,
  badminton,
  tennis,
  basketball,
  volleyball,
  tableTennis,
  swimming,
  other,
}

enum MatchResult { win, draw, loss }

enum DayType { leave, holiday, workFromHome, weeklyOff }

/// Bit 0 is Monday, matching `DateTime.weekday - 1`.
const saturdayAndSunday = 1 << 5 | 1 << 6;

class CheckInOverlap implements Exception {}

class SessionConflict implements Exception {
  const SessionConflict(this.running);

  final Session running;
}

class RoutineRunning implements Exception {}

class Profiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kind => textEnum<ProfileKind>()();

  /// Null for predefined profiles, whose names come from the translation files.
  TextColumn get name => text().nullable()();
  TextColumn get tracking => textEnum<Tracking>()();

  /// Null uses the profile kind's own emoji.
  TextColumn get emoji => text().named('icon_name').nullable()();

  /// Daily goal in the tracking type's own unit: steps, minutes or count.
  IntColumn get goal => integer().nullable()();
  IntColumn get weeklyOff => integer().withDefault(const Constant(0))();
  IntColumn get accent => integer()();
  IntColumn get daysPerWeek =>
      // ignore: recursive_getters, drift reads this expression, it never runs
      integer().check(daysPerWeek.isBetweenValues(1, 7))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  /// Office only: the monthly attendance percentage to stay above.
  IntColumn get attendanceTarget => integer().nullable()();

  /// Minutes after midnight, or null for no reminder.
  IntColumn get reminderAt => integer().nullable()();
  IntColumn get reminderDays => integer().withDefault(const Constant(127))();
}

class Sessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profileId =>
      integer().references(Profiles, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  DateTimeColumn get pausedAt => dateTime().nullable()();
  IntColumn get pausedSeconds => integer().withDefault(const Constant(0))();
  IntColumn get count => integer().nullable()();
  TextColumn get sport => textEnum<Sport>().nullable()();
  TextColumn get result => textEnum<MatchResult>().nullable()();
  IntColumn get ourScore => integer().nullable()();
  IntColumn get theirScore => integer().nullable()();
  IntColumn get steps => integer().nullable()();
  RealColumn get metres => real().nullable()();

  /// True when [metres] came from steps because there was no usable GPS.
  BoolColumn get metresEstimated =>
      boolean().withDefault(const Constant(false))();

  /// Fastest stretch of 1 km and 5 km inside the session, from GPS only.
  IntColumn get bestKmSeconds => integer().nullable()();
  IntColumn get best5kSeconds => integer().nullable()();
}

/// Kept apart from [Sessions] so that lists do not load every point.
class Routes extends Table {
  IntColumn get sessionId =>
      integer().references(Sessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get points => text()();

  @override
  Set<Column> get primaryKey => {sessionId};
}

class DayMarks extends Table {
  IntColumn get profileId =>
      integer().references(Profiles, #id, onDelete: KeyAction.cascade)();

  /// Local calendar day from [dayKey], so time zones cannot shift it.
  TextColumn get day => text()();
  TextColumn get type => textEnum<DayType>()();

  @override
  Set<Column> get primaryKey => {profileId, day};
}

/// Always holds exactly one row, with id 1.
@DataClassName('AppSettings')
class Settings extends Table {
  IntColumn get id =>
      // ignore: recursive_getters, drift reads this expression, it never runs
      integer().withDefault(const Constant(1)).check(id.equals(1))();
  IntColumn get activeProfileId => integer().references(Profiles, #id)();
  BoolColumn get miles => boolean().withDefault(const Constant(false))();
  RealColumn get weightKg => real().nullable()();
  RealColumn get strideMetres => real().nullable()();
  BoolColumn get autoPause => boolean().withDefault(const Constant(true))();
  BoolColumn get voice => boolean().withDefault(const Constant(true))();
  BoolColumn get healthSync => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class Routines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get emoji => text()();

  /// See `encodeBlocks`.
  TextColumn get blocks => text()();
}

/// One go at a routine or a course workout. At most one is unfinished.
class RoutineRuns extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get routineId => integer().nullable().references(
    Routines,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get courseKey => text().nullable()();
  IntColumn get courseDay => integer().nullable()();
  TextColumn get title => text()();
  TextColumn get emoji => text()();

  /// The steps as they were at the start, so later edits do not disturb a run.
  TextColumn get steps => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();

  /// Equal to the number of steps once the last one is done.
  IntColumn get stepIndex => integer().withDefault(const Constant(0))();
  DateTimeColumn get stepStartedAt => dateTime()();
  IntColumn get stepPausedSeconds => integer().withDefault(const Constant(0))();
  DateTimeColumn get pausedAt => dateTime().nullable()();

  /// Distance already covered when the current step began.
  RealColumn get stepMetres => real().withDefault(const Constant(0))();

  /// The run/walk switch: is it a jog now, since when, and the total so far.
  BoolColumn get jogging => boolean().withDefault(const Constant(true))();
  IntColumn get phaseAt => integer().withDefault(const Constant(0))();
  IntColumn get jogSeconds => integer().withDefault(const Constant(0))();

  /// The jogging session that collects the walk and jog steps.
  IntColumn get jogSessionId => integer().nullable().references(
    Sessions,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// See `encodeLog`.
  TextColumn get log => text().withDefault(const Constant('[]'))();
}

/// Courses the person builds from their own routines.
class Courses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get emoji => text()();

  /// JSON list of weeks, each a list of routine ids.
  TextColumn get weeks => text()();
}

@DataClassName('Enrolment')
class CourseProgress extends Table {
  TextColumn get courseKey => text()();

  /// Counts workouts from the start of the course, from 0.
  IntColumn get nextDay => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {courseKey};
}

/// Earned badges stay, even if the sessions behind them are deleted.
@DataClassName('BadgeRow')
class Badges extends Table {
  TextColumn get key => text()();
  DateTimeColumn get earnedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}

typedef ProfileList = ({
  List<Profile> all,
  Profile active,
  AppSettings settings,
});

/// Everything the game rules and the dashboard are worked out from.
typedef Records = ({
  List<Profile> profiles,
  List<Session> sessions,
  Map<int, Map<String, DayType>> marks,
  List<RoutineRun> runs,
  Map<String, DateTime> badges,
  List<Enrolment> courses,
});

@DriftDatabase(
  tables: [
    Profiles,
    Sessions,
    Routes,
    DayMarks,
    Settings,
    Routines,
    RoutineRuns,
    Courses,
    CourseProgress,
    Badges,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'levelup'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seed();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.addColumn(profiles, profiles.sortOrder);
      if (from < 3) await _toVersion3(m);
    },
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<void> _toVersion3(Migrator m) async {
    for (final column in [
      profiles.attendanceTarget,
      profiles.reminderAt,
      profiles.reminderDays,
    ]) {
      await m.addColumn(profiles, column);
    }
    for (final column in [
      settings.miles,
      settings.weightKg,
      settings.strideMetres,
      settings.autoPause,
      settings.voice,
      settings.healthSync,
    ]) {
      await m.addColumn(settings, column);
    }
    await m.addColumn(sessions, sessions.bestKmSeconds);
    await m.addColumn(sessions, sessions.best5kSeconds);
    for (final table in <TableInfo<Table, Object?>>[
      routines,
      routineRuns,
      courses,
      courseProgress,
      badges,
    ]) {
      await m.createTable(table);
    }
    // The column used to hold icon names.
    const faces = {
      'star': '⭐',
      'book': '📚',
      'music': '🎵',
      'gym': '🏋️',
      'meditation': '🧘',
      'water': '💧',
      'walk': '🚶',
      'swim': '🏊',
      'code': '💻',
      'art': '🎨',
      'food': '🍽️',
      'sleep': '😴',
    };
    for (final MapEntry(key: icon, value: emoji) in faces.entries) {
      await customStatement(
        'UPDATE profiles SET icon_name = ? WHERE icon_name = ?',
        [emoji, icon],
      );
    }
  }

  Future<void> _seed() async {
    Future<int> add(
      ProfileKind kind,
      Tracking tracking,
      Palette palette,
      int days, {
      int weeklyOff = 0,
    }) => into(profiles).insert(
      ProfilesCompanion.insert(
        kind: kind,
        tracking: tracking,
        accent: palette.argb,
        daysPerWeek: days,
        weeklyOff: Value(weeklyOff),
      ),
    );
    final jogging = await add(
      ProfileKind.jogging,
      Tracking.steps,
      Palette.ember,
      3,
    );
    await add(ProfileKind.cycling, Tracking.timer, Palette.ocean, 3);
    await add(ProfileKind.sports, Tracking.timer, Palette.lime, 2);
    await add(
      ProfileKind.office,
      Tracking.checkIn,
      Palette.grape,
      5,
      weeklyOff: saturdayAndSunday,
    );
    await into(settings)
        .insert(SettingsCompanion.insert(activeProfileId: jogging));
  }

  Stream<ProfileList> watchProfiles() {
    final query =
        select(profiles).join([
          leftOuterJoin(
            settings,
            settings.activeProfileId.equalsExp(profiles.id),
          ),
        ])..orderBy([
          OrderingTerm.asc(profiles.sortOrder),
          OrderingTerm.asc(profiles.id),
        ]);
    return query.watch().map((rows) {
      final active = rows.firstWhere(
        (row) => row.readTableOrNull(settings) != null,
      );
      return (
        all: [for (final row in rows) row.readTable(profiles)],
        active: active.readTable(profiles),
        settings: active.readTable(settings),
      );
    });
  }

  Future<void> activateProfile(int id) =>
      update(settings).write(SettingsCompanion(activeProfileId: Value(id)));

  Future<void> changeSettings(SettingsCompanion changes) =>
      update(settings).write(changes);

  Future<void> setAccent(int profileId, int argb) =>
      (update(profiles)..where((p) => p.id.equals(profileId))).write(
        ProfilesCompanion(accent: Value(argb)),
      );

  Future<int> createProfile(ProfilesCompanion profile) => transaction(() async {
    final last = profiles.sortOrder.max();
    final highest = await (selectOnly(
      profiles,
    )..addColumns([last])).map((row) => row.read(last)).getSingle();
    final id = await into(profiles)
        .insert(profile.copyWith(sortOrder: Value((highest ?? 0) + 1)));
    await activateProfile(id);
    return id;
  });

  Future<void> reorderProfiles(List<int> ids) => transaction(() async {
    for (final (index, id) in ids.indexed) {
      await updateProfile(id, ProfilesCompanion(sortOrder: Value(index)));
    }
  });

  /// Swaps the profile with the one [by] places away, if there is one.
  Future<void> moveProfile(int id, int by) => transaction(() async {
    final ids = [
      for (final p
          in await (select(profiles)..orderBy([
                (p) => OrderingTerm.asc(p.sortOrder),
                (p) => OrderingTerm.asc(p.id),
              ]))
              .get())
        p.id,
    ];
    final from = ids.indexOf(id), to = from + by;
    if (from < 0 || to < 0 || to >= ids.length) return;
    ids[from] = ids[to];
    ids[to] = id;
    await reorderProfiles(ids);
  });

  Future<void> updateProfile(int id, ProfilesCompanion changes) =>
      (update(profiles)..where((p) => p.id.equals(id))).write(changes);

  /// Deletes a custom profile and everything recorded in it.
  Future<void> deleteProfile(int id) => transaction(() async {
    final fallback = await (select(
      profiles,
    )..where((p) => p.kind.equalsValue(ProfileKind.jogging))).getSingle();
    await activateProfile(fallback.id);
    await (delete(profiles)..where(
          (p) => p.id.equals(id) & p.kind.equalsValue(ProfileKind.custom),
        ))
        .go();
  });

  SimpleSelectStatement<$SessionsTable, Session> _openSessions() =>
      select(sessions)..where((s) => s.endedAt.isNull());

  Future<List<Session>> openSessions() => _openSessions().get();

  Stream<List<Session>> watchOpenSessions() => _openSessions().watch();

  Stream<List<Session>> watchSessions(int profileId) =>
      (select(sessions)
            ..where((s) => s.profileId.equals(profileId))
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)]))
          .watch();

  /// Office may stay open beside one other session; nothing else overlaps.
  Future<Session> startSession(Profile profile, DateTime at, {Sport? sport}) =>
      transaction(() async {
        final isOffice = profile.kind == ProfileKind.office;
        await _checkFree(isOffice: isOffice);
        return into(sessions).insertReturning(
          SessionsCompanion.insert(
            profileId: profile.id,
            startedAt: at,
            sport: Value(sport),
          ),
        );
      });

  Future<void> _checkFree({required bool isOffice}) async {
    if (!isOffice && await activeRun() != null) {
      throw RoutineRunning();
    }
    final open = await (select(sessions).join([
      innerJoin(profiles, profiles.id.equalsExp(sessions.profileId)),
    ])..where(sessions.endedAt.isNull())).get();
    for (final row in open) {
      final otherIsOffice = row.readTable(profiles).kind == ProfileKind.office;
      if (otherIsOffice == isOffice) {
        throw SessionConflict(row.readTable(sessions));
      }
    }
  }

  SimpleSelectStatement<$RoutineRunsTable, RoutineRun> _activeRun() =>
      select(routineRuns)
        ..where((r) => r.endedAt.isNull())
        ..limit(1);

  Future<RoutineRun?> activeRun() => _activeRun().getSingleOrNull();

  Stream<RoutineRun?> watchActiveRun() => _activeRun().watchSingleOrNull();

  Stream<List<Routine>> watchRoutines() => select(routines).watch();

  Stream<List<Course>> watchCourses() => select(courses).watch();

  Future<void> saveRoutine(RoutinesCompanion routine) =>
      into(routines).insertOnConflictUpdate(routine);

  Future<void> deleteRoutine(int id) =>
      (delete(routines)..where((r) => r.id.equals(id))).go();

  Future<void> saveCourse(CoursesCompanion course) =>
      into(courses).insertOnConflictUpdate(course);

  Future<void> deleteCourse(int id) => transaction(() async {
    await (delete(courses)..where((c) => c.id.equals(id))).go();
    await leaveCourse(customCourseKey(id));
  });

  Stream<Enrolment?> watchEnrolment(String key) => (select(
    courseProgress,
  )..where((c) => c.courseKey.equals(key))).watchSingleOrNull();

  Future<void> setCourseDay(String key, int day) => into(courseProgress)
      .insertOnConflictUpdate(
        CourseProgressCompanion.insert(courseKey: key, nextDay: Value(day)),
      );

  Future<void> leaveCourse(String key) =>
      (delete(courseProgress)..where((c) => c.courseKey.equals(key))).go();

  Future<Profile> joggingProfile() => (select(
    profiles,
  )..where((p) => p.kind.equalsValue(ProfileKind.jogging))).getSingle();

  /// Walk and jog steps share one jogging session for the whole run.
  Future<RoutineRun> startRun({
    required String title,
    required String emoji,
    required List<RoutineStep> steps,
    required DateTime at,
    int? routineId,
    String? courseKey,
    int? courseDay,
  }) => transaction(() async {
    await _checkFree(isOffice: false);
    final session = steps.any((s) => s.moves)
        ? await startSession(await joggingProfile(), at)
        : null;
    return into(routineRuns).insertReturning(
      RoutineRunsCompanion.insert(
        title: title,
        emoji: emoji,
        steps: encodeSteps(steps),
        startedAt: at,
        stepStartedAt: at,
        routineId: Value(routineId),
        courseKey: Value(courseKey),
        courseDay: Value(courseDay),
        jogSessionId: Value(session?.id),
      ),
    );
  });

  Future<void> saveRun(RoutineRun run) => update(routineRuns).replace(run);

  /// Stores what the run achieved: the jogging session, then every other step
  /// in the profile it is linked to.
  Future<void> finishRun(
    RoutineRun run, {
    MotionLog? motion,
    bool autoPause = false,
  }) => transaction(() async {
    final log = decodeLog(run.log);
    final end = log.lastOrNull?.end ?? run.startedAt;
    final moving = log
        .where((e) => e.step.moves)
        .fold(0, (sum, e) => sum + e.seconds);
    if (run.jogSessionId case final id?) {
      if (moving == 0) {
        await deleteSession(id);
      } else {
        final session = await (select(
          sessions,
        )..where((s) => s.id.equals(id))).getSingle();
        await finishSession(
          session.copyWith(
            pausedAt: const Value(null),
            pausedSeconds: end.difference(session.startedAt).inSeconds - moving,
          ),
          end,
          motion: motion,
          autoPause: autoPause,
        );
      }
    }
    final known = {for (final p in await select(profiles).get()) p.id: p};
    for (final entry in log.where((e) => !e.step.moves)) {
      final profile = known[entry.step.profileId];
      if (profile == null || entry.seconds == 0) continue;
      switch (profile.tracking) {
        case Tracking.timer || Tracking.steps:
          await into(sessions).insert(
            SessionsCompanion.insert(
              profileId: profile.id,
              startedAt: entry.start,
              endedAt: Value(entry.end),
              pausedSeconds: Value(
                entry.end.difference(entry.start).inSeconds - entry.seconds,
              ),
              sport: Value(
                profile.kind == ProfileKind.sports ? Sport.other : null,
              ),
            ),
          );
        case Tracking.counter:
          final isReps = entry.step.end == StepEnd.reps;
          await changeCount(
            profile.id,
            entry.start,
            isReps ? entry.step.amount : 1,
          );
        case Tracking.checkIn:
          if (profile.kind != ProfileKind.office &&
              await _sessionOn(profile.id, entry.start) == null) {
            await _insertInstant(profile.id, entry.start);
          }
      }
    }
    await saveRun(run.copyWith(endedAt: Value(end)));
    // Skipping to the summary early still leaves the workout to be done.
    if ((run.courseKey, run.courseDay) case (final key?, final day?)
        when run.stepIndex >= decodeSteps(run.steps).length) {
      await (update(courseProgress)
            ..where((c) => c.courseKey.equals(key) & c.nextDay.equals(day)))
          .write(CourseProgressCompanion(nextDay: Value(day + 1)));
    }
  });

  Future<void> discardRun(RoutineRun run) => transaction(() async {
    await (delete(routineRuns)..where((r) => r.id.equals(run.id))).go();
    if (run.jogSessionId case final id?) await deleteSession(id);
  });

  Future<Records> _records() => transaction(() async {
    final marks = <int, Map<String, DayType>>{};
    for (final row in await select(dayMarks).get()) {
      (marks[row.profileId] ??= {})[row.day] = row.type;
    }
    return (
      profiles:
          await (select(profiles)..orderBy([
                (p) => OrderingTerm.asc(p.sortOrder),
                (p) => OrderingTerm.asc(p.id),
              ]))
              .get(),
      sessions: await (select(
        sessions,
      )..orderBy([(s) => OrderingTerm.desc(s.startedAt)])).get(),
      marks: marks,
      runs: await (select(
        routineRuns,
      )..where((r) => r.endedAt.isNotNull())).get(),
      badges: {
        for (final row in await select(badges).get()) row.key: row.earnedAt,
      },
      courses: await select(courseProgress).get(),
    );
  });

  // shortcut: rereads every session on each change, add stored totals if a
  // history of many years makes it slow
  Stream<Records> watchRecords() async* {
    yield await _records();
    yield* tableUpdates(
      TableUpdateQuery.onAllTables([
        profiles,
        sessions,
        dayMarks,
        routineRuns,
        badges,
        courseProgress,
      ]),
    ).asyncMap((_) => _records());
  }

  Future<void> addBadges(Iterable<String> keys, DateTime at) => batch(
    (b) => b.insertAll(badges, [
      for (final key in keys) BadgesCompanion.insert(key: key, earnedAt: at),
    ], mode: InsertMode.insertOrIgnore),
  );

  Future<void> pauseSession(Session session, DateTime at) =>
      _writeSession(session.id, SessionsCompanion(pausedAt: Value(at)));

  /// Returns the session as it is after resuming.
  Future<Session> resumeSession(Session session, DateTime at) async {
    final resumed = session.copyWith(
      pausedAt: const Value(null),
      pausedSeconds: session.pausedSecondsAt(at),
    );
    await update(sessions).replace(resumed);
    return resumed;
  }

  Future<void> finishSession(
    Session session,
    DateTime at, {
    MatchResult? result,
    int? ourScore,
    int? theirScore,
    MotionLog? motion,
    bool autoPause = false,
  }) async {
    if (at.isBefore(session.startedAt)) {
      throw ArgumentError.value(at, 'at', 'ends before the session started');
    }
    final route = motion == null ? '' : encodeRoute(motion.segments);
    await transaction(() async {
      await _writeSession(
        session.id,
        SessionsCompanion(
          endedAt: Value(at),
          pausedAt: const Value(null),
          pausedSeconds: Value(
            session.pausedSecondsAt(at) +
                (autoPause ? motion?.stillSeconds ?? 0 : 0),
          ),
          result: Value(result),
          ourScore: Value(ourScore),
          theirScore: Value(theirScore),
          steps: Value(
            motion == null || motion.steps == 0 ? null : motion.steps,
          ),
          metres: Value(
            motion == null || motion.metres == 0 ? null : motion.metres,
          ),
          metresEstimated: Value(motion?.isEstimated ?? false),
          bestKmSeconds: Value(motion?.fastest(1000)),
          best5kSeconds: Value(motion?.fastest(5000)),
        ),
      );
      if (route.isNotEmpty) {
        await into(routes).insert(
          RoutesCompanion.insert(sessionId: Value(session.id), points: route),
        );
      }
    });
  }

  /// Empty when the session has no route.
  Stream<String> watchRoute(int sessionId) =>
      (select(routes)..where((r) => r.sessionId.equals(sessionId)))
          .watchSingleOrNull()
          .map((row) => row?.points ?? '');

  /// Adds an office check-in, or corrects the one with [id]. A null [end]
  /// means still checked in.
  Future<void> saveCheckIn(
    int profileId, {
    int? id,
    required DateTime start,
    DateTime? end,
  }) => transaction(() async {
    if (end != null && end.isBefore(start)) {
      throw ArgumentError.value(end, 'end', 'is before the check-in');
    }
    final others =
        await (select(sessions)..where(
              (s) =>
                  s.profileId.equals(profileId) &
                  (id == null ? const Constant(true) : s.id.equals(id).not()) &
                  (s.endedAt.isNull() | s.endedAt.isBiggerThanValue(start)) &
                  (end == null
                      ? const Constant(true)
                      : s.startedAt.isSmallerThanValue(end)),
            ))
            .get();
    if (others.isNotEmpty) throw CheckInOverlap();
    final times = SessionsCompanion(
      profileId: Value(profileId),
      startedAt: Value(start),
      endedAt: Value(end),
    );
    if (id == null) {
      await into(sessions).insert(times);
    } else {
      await _writeSession(id, times);
    }
  });

  Future<void> _writeSession(int id, SessionsCompanion changes) =>
      (update(sessions)..where((s) => s.id.equals(id))).write(changes);

  Future<void> deleteSession(int id) =>
      (delete(sessions)..where((s) => s.id.equals(id))).go();

  /// Adds [delta] to the day's single counter row. Zero removes the row.
  Future<void> changeCount(int profileId, DateTime at, int delta) =>
      transaction(() async {
        final today = await _sessionOn(profileId, at);
        final count = (today?.count ?? 0) + delta;
        if (count <= 0) {
          if (today != null) await deleteSession(today.id);
        } else if (today != null) {
          await _writeSession(today.id, SessionsCompanion(count: Value(count)));
        } else {
          await _insertInstant(profileId, at, count: count);
        }
      });

  /// Custom check-ins are a once-a-day tick, so checking in twice undoes it.
  Future<void> toggleCheckIn(int profileId, DateTime at) =>
      transaction(() async {
        final today = await _sessionOn(profileId, at);
        if (today != null) {
          await deleteSession(today.id);
        } else {
          await _insertInstant(profileId, at);
        }
      });

  Future<void> _insertInstant(int profileId, DateTime at, {int? count}) =>
      into(sessions).insert(
        SessionsCompanion.insert(
          profileId: profileId,
          startedAt: at,
          endedAt: Value(at),
          count: Value(count),
        ),
      );

  Future<Session?> _sessionOn(int profileId, DateTime at) {
    final from = DateTime(at.year, at.month, at.day);
    final to = DateTime(at.year, at.month, at.day + 1);
    return (select(sessions)
          ..where(
            (s) =>
                s.profileId.equals(profileId) &
                s.startedAt.isBiggerOrEqualValue(from) &
                s.startedAt.isSmallerThanValue(to),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  Stream<Map<String, DayType>> watchDayMarks(int profileId) =>
      (select(dayMarks)..where((d) => d.profileId.equals(profileId)))
          .watch()
          .map((rows) => {for (final row in rows) row.day: row.type});

  Future<void> markDay(int profileId, DateTime day, DayType? type) =>
      type == null
      ? (delete(dayMarks)..where(
              (d) => d.profileId.equals(profileId) & d.day.equals(dayKey(day)),
            ))
            .go()
      : into(dayMarks).insertOnConflictUpdate(
          DayMarksCompanion.insert(
            profileId: profileId,
            day: dayKey(day),
            type: type,
          ),
        );
}

/// `yyyy-MM-dd` for the local calendar day.
String dayKey(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-'
    '${day.day.toString().padLeft(2, '0')}';

extension SessionTime on Session {
  int pausedSecondsAt(DateTime now) =>
      pausedSeconds +
      (pausedAt == null ? 0 : now.difference(pausedAt!).inSeconds);

  /// Active time, worked out from stored times so it survives a restart.
  Duration elapsed(DateTime now) {
    final end = endedAt ?? now;
    final active =
        end.difference(startedAt) - Duration(seconds: pausedSecondsAt(end));
    return active.isNegative ? Duration.zero : active;
  }
}
