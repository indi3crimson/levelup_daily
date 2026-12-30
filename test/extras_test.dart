import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/attendance/attendance.dart';
import 'package:levelupdaily/attendance/attendance_csv.dart';
import 'package:levelupdaily/dashboard/period.dart';
import 'package:levelupdaily/data/backup.dart';
import 'package:levelupdaily/data/database.dart';
import 'package:levelupdaily/device/health.dart';
import 'package:levelupdaily/device/reminders.dart';
import 'package:levelupdaily/game/rules.dart';
import 'package:levelupdaily/home/shell.dart';
import 'package:levelupdaily/l10n/app_localizations_en.dart';
import 'package:levelupdaily/profiles/emoji_sheet.dart';
import 'package:levelupdaily/settings/settings_scope.dart';
import 'package:levelupdaily/settings/settings_screen.dart';
import 'package:levelupdaily/tracking/calories.dart';
import 'package:levelupdaily/tracking/coach.dart';

import 'helpers.dart';

void main() {
  final l10n = AppLocalizationsEn();
  final now = DateTime(2026, 7, 15, 12);
  late AppDatabase db;
  late Profile jogging, office;

  setUp(() async {
    db = memoryDatabase();
    jogging = await profileOf(db, ProfileKind.jogging);
    office = await profileOf(db, ProfileKind.office);
  });
  tearDown(() => db.close());

  Future<AppSettings> settings() async =>
      (await db.watchProfiles().first).settings;

  group('backup', () {
    Future<void> fill() async {
      final run = await record(db, jogging.id, now, 30, metres: 5000, steps: 9);
      await db
          .into(db.routes)
          .insert(
            RoutesCompanion.insert(
              sessionId: Value(run.id),
              points: '1.00000,2.00000 1.00100,2.00000',
            ),
          );
      await customProfile(db, Tracking.counter, goal: 8);
      await db.markDay(office.id, now, DayType.leave);
      await db.changeSettings(
        const SettingsCompanion(weightKg: Value(70), miles: Value(true)),
      );
      await db.saveRoutine(
        RoutinesCompanion.insert(name: 'R', emoji: '🔁', blocks: '[]'),
      );
      await db.setCourseDay('first_5k', 3);
      await db.addBadges(['run5k'], now);
    }

    test('restores everything into an empty app', () async {
      await fill();
      final file = await db.exportBackup();
      final other = memoryDatabase();
      addTearDown(other.close);
      await other.importBackup(file);
      expect(jsonDecode(await other.exportBackup()), jsonDecode(file));
    });

    test('rejects damaged files and keeps the data', () async {
      await fill();
      final good = await db.exportBackup();
      Map<String, dynamic> copy() => jsonDecode(good) as Map<String, dynamic>;
      final bad = [
        '',
        '[]',
        '{}',
        good.substring(0, good.length ~/ 2),
        jsonEncode(copy()..remove('sessions')),
        jsonEncode(copy()..['profiles'] = <Object>[]),
        jsonEncode(copy()..['settings'] = <Object>[]),
        jsonEncode(
          copy()
            ..['sessions'] = [
              {...(copy()['sessions'] as List).first as Map, 'profileId': 999},
            ],
        ),
        jsonEncode(
          copy()
            ..['routines'] = [
              {'id': 1, 'name': 'R', 'emoji': '🔁', 'blocks': '{"no":1}'},
            ],
        ),
      ];
      for (final file in bad) {
        await expectLater(
          db.importBackup(file),
          throwsFormatException,
          reason: file,
        );
      }
      await expectLater(
        db.importBackup(jsonEncode(copy()..['version'] = 99)),
        throwsA(isA<BackupTooNew>()),
      );
      expect(await db.exportBackup(), good);
    });
  });

  test('distance and pace follow the chosen unit', () {
    final km = Units(l10n, miles: false), miles = Units(l10n, miles: true);
    const half = Duration(minutes: 30);
    expect(km.distanceWithUnit(5000), '5.00 km');
    expect(miles.distanceWithUnit(5000), '3.11 mi');
    expect(km.pace(5000, half), '06:00');
    expect(miles.pace(5000, half), '09:39');
    expect(km.speed(5000, half), '10.0');
  });

  test('new kilometres are spoken once, and not after a relaunch', () {
    final units = Units(l10n, miles: false);
    const time = Duration(minutes: 12);
    String? at(SplitAnnouncer s, double m) =>
        s.check(units, m, time, asSpeed: false);
    final fresh = SplitAnnouncer();
    expect(at(fresh, 0), isNull);
    expect(at(fresh, 999), isNull);
    expect(at(fresh, 2000), '2 kilometres. Pace 6 0 per kilometre.');
    expect(at(fresh, 2100), isNull);
    expect(at(SplitAnnouncer(), 2100), isNull);
  });

  test('calories need a weight and an activity that has a value', () async {
    final run = await record(db, jogging.id, now, 60, metres: 10000);
    expect(caloriesFor(jogging, run, 70), 700);
    expect(caloriesFor(jogging, run, null), isNull);
    expect(caloriesFor(office, run, 70), isNull);
  });

  test('step length is learned from GPS jogs only', () async {
    expect(strideFrom(const []), isNull);
    await record(db, jogging.id, now, 10, metres: 900, steps: 1000);
    expect(
      strideFrom(await db.watchSessions(jogging.id).first),
      closeTo(0.9, 0.001),
    );
  });

  test('reminders skip done days, other weekdays and the past', () async {
    // Mondays and Wednesdays at 18:30. 15 July 2026 is a Wednesday.
    await db.updateProfile(
      jogging.id,
      const ProfilesCompanion(
        reminderAt: Value(18 * 60 + 30),
        reminderDays: Value(1 | 1 << 2),
      ),
    );
    Future<List<DateTime>> plan(DateTime at) async => [
      for (final a in planAlarms(
        Game.of(await db.watchRecords().first, at),
        l10n,
        at,
      ))
        a.at,
    ];
    DateTime at(int day) => DateTime(2026, 7, day, 18, 30);
    expect(await plan(now), [at(15), at(20), at(22), at(27)]);
    expect((await plan(DateTime(2026, 7, 15, 19))).first, at(20));
    await record(db, jogging.id, now, 10);
    expect((await plan(now)).first, at(20));
  });

  test('a forgotten check-out is reminded after ten hours', () async {
    await db.startSession(office, now);
    final game = Game.of(await db.watchRecords().first, now);
    final alarm = planAlarms(game, l10n, now).single;
    expect(alarm.at, now.add(const Duration(hours: 10)));
    expect(alarm.profileId, office.id);
  });

  test('the attendance outlook says how many days can be missed', () async {
    // July 2026 has 23 working days, 11 of them from the 1st to the 15th.
    for (var d = 1; d <= 15; d++) {
      final day = DateTime(2026, 7, d, 9);
      if (!isOnDay(office.weeklyOff, day)) await record(db, office.id, day, 60);
    }
    Future<({int? canMiss, int best})> outlook(int target) async =>
        attendanceOutlook(
          month: DateTime(2026, 7),
          today: now,
          weeklyOff: office.weeklyOff,
          target: target,
          sessions: await db.watchSessions(office.id).first,
          marks: await db.watchDayMarks(office.id).first,
        );
    // 75% of 23 is 17.25, so 18 days are needed.
    expect(await outlook(75), (canMiss: 5, best: 100));
    await db.markDay(office.id, DateTime(2026, 7, 16), DayType.leave);
    // Leave is not expected: 75% of 22 is 16.5, so 17 days.
    expect(await outlook(75), (canMiss: 5, best: 100));
    final sessions = await db.watchSessions(office.id).first;
    for (final s in sessions.take(3)) {
      await db.deleteSession(s.id);
    }
    expect((await outlook(95)).canMiss, isNull);
  });

  test('the attendance file has a line for each check-in and day', () async {
    await record(db, office.id, DateTime(2026, 7, 1, 9), 450);
    await db.markDay(office.id, DateTime(2026, 7, 2), DayType.leave);
    final csv = attendanceCsv(
      month: DateTime(2026, 7),
      today: DateTime(2026, 7, 4),
      weeklyOff: office.weeklyOff,
      sessions: await db.watchSessions(office.id).first,
      marks: await db.watchDayMarks(office.id).first,
      l10n: l10n,
    );
    expect(csv.trim().split('\r\n'), [
      'Date,Status,Check-in,Check-out,Hours',
      '2026-07-01,Present,09:00,16:30,7.50',
      '2026-07-02,Leave,,,',
      '2026-07-03,Absent,,,',
      '2026-07-04,Weekly off,,,',
    ]);
  });

  test('Health Connect gets exercise, but not office time', () async {
    await db.changeSettings(const SettingsCompanion(weightKg: Value(70)));
    final run = await record(db, jogging.id, now, 60, metres: 10000);
    final sent = healthRecord(jogging, run, await settings(), l10n)!;
    expect(sent['type'], 'jogging');
    expect(sent['calories'], 700);
    expect(sent.containsKey('steps'), isFalse);
    final day = await record(db, office.id, now, 60);
    expect(healthRecord(office, day, await settings(), l10n), isNull);
  });

  test('the home screen widget gets the week of the profile', () async {
    await record(db, jogging.id, now, 10);
    final game = Game.of(await db.watchRecords().first, now);
    final data = widgetData(jogging, game.profiles[jogging.id]!, l10n);
    expect((data['done'], data['target']), (1, 3));
    expect(data['week'], '1 of 3 days this week');
    expect(data['emoji'], '🏃');
  });

  test('chart bars cover the whole period', () async {
    expect(Period(Span.week, now).bars.first, DateTime(2026, 7, 13));
    expect(Period(Span.month, now).bars, hasLength(31));
    expect(Period(Span.year, now).bars, hasLength(12));
    expect(Period(Span.month, now).move(-5).start, DateTime(2026, 2));
    final s = await record(db, jogging.id, now, 10);
    expect(Period(Span.week, now).totals([s], (_) => 5), [0, 0, 5, 0, 0, 0, 0]);
  });

  test('one emoji is accepted, however it is built', () {
    for (final emoji in [
      '🏃',
      '🏋️‍♀️',
      '👨‍👩‍👧',
      '🇮🇳',
      '👍🏽',
      '❤️',
      '5️⃣',
    ]) {
      expect(isSingleEmoji(emoji), isTrue, reason: emoji);
    }
    for (final text in ['', 'a', '5', '🏃🏃', 'a🏃', '!']) {
      expect(isSingleEmoji(text), isFalse, reason: text);
    }
  });
}
