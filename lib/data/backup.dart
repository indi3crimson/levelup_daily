import 'dart:convert';

import 'package:drift/drift.dart';

import '../plan/routine.dart';
import '../tracking/motion_log.dart';
import 'database.dart';

class BackupTooNew implements Exception {}

/// Reads and writes the whole database as one JSON file.
extension Backup on AppDatabase {
  static const _app = 'levelupdaily';

  /// Parents first, so that foreign keys hold while restoring.
  List<TableInfo<Table, DataClass>> get _tables => [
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

  Future<String> exportBackup() => transaction(() async {
    final data = <String, List<Map<String, dynamic>>>{};
    for (final table in _tables) {
      data[table.actualTableName] = [
        for (final row in await select(table).get()) row.toJson(),
      ];
    }
    return jsonEncode({'app': _app, 'version': schemaVersion, ...data});
  });

  /// True while a session other than office time, or a routine, is under way.
  /// Its sensor log is not in the database, so it cannot be moved or replaced.
  Future<bool> hasLiveSession() async {
    if (await activeRun() != null) return true;
    final office = await (select(
      profiles,
    )..where((p) => p.kind.equalsValue(ProfileKind.office))).get();
    final ids = {for (final p in office) p.id};
    final open = await openSessions();
    return open.any((s) => !ids.contains(s.profileId));
  }

  /// Replaces everything with [json], or changes nothing and throws:
  /// [BackupTooNew] or [FormatException].
  Future<void> importBackup(String json) async {
    final Insertables rows;
    try {
      final file = jsonDecode(json) as Map<String, dynamic>;
      if (file['app'] != _app) throw const FormatException('Not a backup');
      final version = file['version'] as int;
      if (version > schemaVersion) throw BackupTooNew();
      rows = _parse(file);
    } on TypeError {
      throw const FormatException('Unexpected contents');
    } on ArgumentError {
      // An unknown enum name.
      throw const FormatException('Unexpected contents');
    }
    try {
      await transaction(() async {
        for (final table in _tables.reversed) {
          await delete(table).go();
        }
        for (final (table, row) in rows) {
          await into(table).insert(row);
        }
        // Without these the app could not open again.
        await joggingProfile();
        await select(settings).getSingle();
      });
    } on Exception catch (e) {
      throw FormatException('Rejected by the database: $e');
    } on StateError {
      throw const FormatException('A required row is missing');
    }
  }

  Insertables _parse(Map<String, dynamic> file) {
    List<(TableInfo<Table, DataClass>, Insertable<DataClass>)> read<
      D extends DataClass
    >(TableInfo<Table, D> table, D Function(Map<String, dynamic>) parse) => [
      for (final row in file[table.actualTableName] as List)
        (table, parse(row as Map<String, dynamic>) as Insertable<DataClass>),
    ];
    final result = [
      ...read(profiles, Profile.fromJson),
      ...read(sessions, Session.fromJson),
      ...read(routes, Route.fromJson),
      ...read(dayMarks, DayMark.fromJson),
      ...read(settings, AppSettings.fromJson),
      ...read(routines, Routine.fromJson),
      ...read(routineRuns, RoutineRun.fromJson),
      ...read(courses, Course.fromJson),
      ...read(courseProgress, Enrolment.fromJson),
      ...read(badges, BadgeRow.fromJson),
    ];
    // Text columns that hold JSON would otherwise fail later, on a screen.
    for (final (_, row) in result) {
      switch (row) {
        case Route(:final points):
          decodeRoute(points);
        case Routine(:final blocks):
          decodeBlocks(blocks);
        case RoutineRun(:final steps, :final log):
          decodeSteps(steps);
          decodeLog(log);
        case Course(:final weeks):
          decodeWeeks(weeks).expand((week) => week).toList();
      }
    }
    return result;
  }
}

typedef Insertables =
    List<(TableInfo<Table, DataClass>, Insertable<DataClass>)>;
