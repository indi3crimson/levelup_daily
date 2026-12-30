import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/data/database.dart';

void main() {
  // Each test closes its database before the next one opens.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final nine = DateTime(2026, 3, 10, 9);
  DateTime after(int minutes) => nine.add(Duration(minutes: minutes));

  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<Profile> profile(ProfileKind kind) async =>
      (await db.watchProfiles().first).all.firstWhere((p) => p.kind == kind);
  Future<Session> latest(Profile p) async =>
      (await db.watchSessions(p.id).first).first;

  test('a running, paused timer survives an app restart', () async {
    final dir = Directory.systemTemp.createTempSync('levelup');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/db.sqlite');

    var disk = AppDatabase(NativeDatabase(file));
    final jog = (await disk.watchProfiles().first).active;
    await disk.startSession(jog, nine);
    await disk.pauseSession(
      (await disk.watchSessions(jog.id).first).single,
      after(10),
    );
    await disk.close();

    disk = AppDatabase(NativeDatabase(file));
    addTearDown(() => disk.close());
    var session = (await disk.watchOpenSessions().first).single;
    expect(session.elapsed(after(30)), const Duration(minutes: 10));

    await disk.resumeSession(session, after(30));
    session = (await disk.watchOpenSessions().first).single;
    expect(session.elapsed(after(35)), const Duration(minutes: 15));
  });

  test('finishing while paused leaves the pause out', () async {
    final jog = await profile(ProfileKind.jogging);
    await db.startSession(jog, nine);
    await db.pauseSession(await latest(jog), after(20));
    await db.finishSession(await latest(jog), after(60));
    expect(
      (await latest(jog)).elapsed(after(999)),
      const Duration(minutes: 20),
    );
  });

  test('a session cannot end before it started', () async {
    final jog = await profile(ProfileKind.jogging);
    await db.startSession(jog, nine);
    final session = await latest(jog);
    expect(() => db.finishSession(session, after(-1)), throwsArgumentError);
  });

  test('office overlaps one activity, and nothing else overlaps', () async {
    final office = await profile(ProfileKind.office);
    final jog = await profile(ProfileKind.jogging);
    final ride = await profile(ProfileKind.cycling);

    await db.startSession(office, nine);
    await db.startSession(jog, after(1));
    await expectLater(
      db.startSession(ride, after(2)),
      throwsA(
        isA<SessionConflict>().having(
          (e) => e.running.profileId,
          'running',
          jog.id,
        ),
      ),
    );
    await expectLater(
      db.startSession(office, after(2)),
      throwsA(isA<SessionConflict>()),
    );

    await db.finishSession(await latest(jog), after(3));
    await db.startSession(ride, after(4));
    expect(await db.watchOpenSessions().first, hasLength(2));
  });

  test('the counter keeps one row a day and never goes below zero', () async {
    final id = (await profile(ProfileKind.sports)).id;
    await db.changeCount(id, nine, 1);
    await db.changeCount(id, after(5), 1);
    await db.changeCount(id, nine.add(const Duration(days: 1)), 1);
    expect((await db.watchSessions(id).first).map((s) => s.count), [1, 2]);

    await db.changeCount(id, nine, -5);
    await db.changeCount(id, nine, -1);
    expect((await db.watchSessions(id).first).map((s) => s.count), [1]);
  });

  test('a custom check-in is once a day and can be undone', () async {
    final id = (await profile(ProfileKind.sports)).id;
    await db.toggleCheckIn(id, nine);
    expect(await db.watchSessions(id).first, hasLength(1));
    await db.toggleCheckIn(id, after(60));
    expect(await db.watchSessions(id).first, isEmpty);
  });

  test(
    'deleting removes a custom profile and its data, nothing else',
    () async {
      final id = await db.createProfile(
        ProfilesCompanion.insert(
          kind: ProfileKind.custom,
          name: const Value('Reading'),
          tracking: Tracking.counter,
          accent: 0xFF00B894,
          daysPerWeek: 4,
        ),
      );
      await db.changeCount(id, nine, 3);
      await db.deleteProfile(id);

      final list = await db.watchProfiles().first;
      expect(list.all, hasLength(4));
      expect(list.active.kind, ProfileKind.jogging);
      expect(await db.select(db.sessions).get(), isEmpty);

      await db.deleteProfile(list.all.last.id);
      expect((await db.watchProfiles().first).all, hasLength(4));
    },
  );

  test('a new profile order is stored, and new profiles go last', () async {
    Future<List<ProfileKind>> order() async => [
      for (final p in (await db.watchProfiles().first).all) p.kind,
    ];
    final ids = [for (final p in (await db.watchProfiles().first).all) p.id];
    await db.reorderProfiles(ids.reversed.toList());
    expect(await order(), [
      ProfileKind.office,
      ProfileKind.sports,
      ProfileKind.cycling,
      ProfileKind.jogging,
    ]);

    await db.createProfile(
      ProfilesCompanion.insert(
        kind: ProfileKind.custom,
        tracking: Tracking.timer,
        accent: 0xFF00B894,
        daysPerWeek: 3,
      ),
    );
    expect((await order()).last, ProfileKind.custom);
  });

  test('upgrading from the first version keeps recorded data', () async {
    final dir = Directory.systemTemp.createTempSync('levelup');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/db.sqlite');
    var disk = AppDatabase(NativeDatabase(file));
    final jog = (await disk.watchProfiles().first).active;
    await disk.startSession(jog, nine);
    await disk.createProfile(
      ProfilesCompanion.insert(
        kind: ProfileKind.custom,
        tracking: Tracking.timer,
        accent: 0xFF000000,
        daysPerWeek: 3,
        emoji: const Value('meditation'),
      ),
    );
    // Undo everything that later versions added.
    for (final (table, columns) in [
      ('profiles', 'sort_order attendance_target reminder_at reminder_days'),
      ('sessions', 'best_km_seconds best5k_seconds'),
      (
        'settings',
        'miles weight_kg stride_metres auto_pause voice health_sync',
      ),
    ]) {
      for (final column in columns.split(' ')) {
        await disk.customStatement('ALTER TABLE $table DROP COLUMN $column');
      }
    }
    for (final table in [
      'routine_runs',
      'routines',
      'courses',
      'course_progress',
      'badges',
    ]) {
      await disk.customStatement('DROP TABLE $table');
    }
    await disk.customStatement('PRAGMA user_version = 1');
    await disk.close();

    disk = AppDatabase(NativeDatabase(file));
    addTearDown(() => disk.close());
    expect((await disk.watchProfiles().first).all.map((p) => p.kind), [
      ProfileKind.jogging,
      ProfileKind.cycling,
      ProfileKind.sports,
      ProfileKind.office,
      ProfileKind.custom,
    ]);
    // Icon names became emoji.
    expect((await disk.watchProfiles().first).all.last.emoji, '🧘');
    expect((await disk.watchRecords().first).badges, isEmpty);
    expect(await disk.watchSessions(jog.id).first, hasLength(1));
  });

  group('editing office check-ins', () {
    late int office;
    setUp(() async => office = (await profile(ProfileKind.office)).id);
    Future<List<Session>> all() => db.watchSessions(office).first;

    test('both times can be corrected', () async {
      await db.saveCheckIn(office, start: nine, end: after(60));
      final id = (await all()).single.id;
      await db.saveCheckIn(office, id: id, start: after(-30), end: after(90));
      expect((await all()).single.elapsed(nine), const Duration(hours: 2));
    });

    test('overlaps are refused, back-to-back is fine', () async {
      await db.saveCheckIn(office, start: nine, end: after(60));
      await db.saveCheckIn(office, start: after(60), end: after(120));
      for (final (from, to) in [(30, 45), (-10, 10), (-10, 200)]) {
        await expectLater(
          db.saveCheckIn(office, start: after(from), end: after(to)),
          throwsA(isA<CheckInOverlap>()),
        );
      }
      await expectLater(
        db.saveCheckIn(office, id: (await all()).first.id, start: after(30)),
        throwsA(isA<CheckInOverlap>()),
      );
      expect(await all(), hasLength(2));
    });

    test('an earlier day can be added while checked in today', () async {
      await db.saveCheckIn(office, start: nine);
      await db.saveCheckIn(office, start: after(-1440), end: after(-1000));
      await expectLater(
        db.saveCheckIn(office, start: after(10), end: after(20)),
        throwsA(isA<CheckInOverlap>()),
      );
    });

    test('check-out before check-in is refused', () async {
      await expectLater(
        db.saveCheckIn(office, start: nine, end: after(-1)),
        throwsArgumentError,
      );
      expect(await all(), isEmpty);
    });
  });
}
