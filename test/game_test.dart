import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/data/database.dart';
import 'package:levelupdaily/game/badges.dart';
import 'package:levelupdaily/game/mascot.dart';
import 'package:levelupdaily/game/records.dart';
import 'package:levelupdaily/game/rules.dart';

import 'helpers.dart';

void main() {
  // A Wednesday.
  final now = DateTime(2026, 7, 15, 20);
  late AppDatabase db;
  late int jogging, office;

  setUp(() async {
    db = memoryDatabase();
    jogging = (await profileOf(db, ProfileKind.jogging)).id;
    office = (await profileOf(db, ProfileKind.office)).id;
  });
  tearDown(() => db.close());

  Future<Game> game() async => Game.of(await db.watchRecords().first, now);
  DateTime day(int d, [int hour = 9]) => DateTime(2026, 7, d, hour);

  test('level N costs 100 x N XP', () {
    expect(Rules.levelFor(0), 1);
    expect(Rules.levelFor(99), 1);
    expect(Rules.levelFor(100), 2);
    expect(Rules.levelFor(299), 2);
    expect(Rules.levelFor(300), 3);
    for (var level = 1; level < 30; level++) {
      expect(Rules.levelFor(Rules.xpAtLevel(level)), level);
      if (level > 1) {
        expect(Rules.levelFor(Rules.xpAtLevel(level) - 1), level - 1);
      }
    }
  });

  test('a minute is one XP, up to 120 a day for each profile', () async {
    await record(db, jogging, day(13), 45);
    expect((await game()).profiles[jogging]!.xp, 45);
    await record(db, jogging, day(13, 12), 200);
    expect((await game()).profiles[jogging]!.xp, 120);
    await record(db, jogging, day(14), 10);
    expect((await game()).profiles[jogging]!.xp, 130);
  });

  test('office days earn 20 XP once, also when working from home', () async {
    await record(db, office, day(13), 60);
    await record(db, office, day(13, 14), 60);
    await db.markDay(office, day(14), DayType.workFromHome);
    await db.markDay(office, day(15), DayType.leave);
    // Planned ahead, so not earned yet.
    await db.markDay(office, day(17), DayType.workFromHome);
    expect((await game()).profiles[office]!.xp, 40);
  });

  test('a counter earns XP only when its goal is met', () async {
    final water = await customProfile(db, Tracking.counter, goal: 3);
    await db.changeCount(water, day(13), 2);
    var state = (await game()).profiles[water]!;
    expect((state.xp, state.activeDays.length), (0, 0));
    await db.changeCount(water, day(13), 1);
    state = (await game()).profiles[water]!;
    expect((state.xp, state.activeDays.length), (10, 1));
  });

  test('a streak counts full weeks and forgives the current one', () async {
    // Target is 3 days a week. Weeks start on 29 June, 6 and 13 July.
    for (final d in [
      DateTime(2026, 6, 29),
      DateTime(2026, 6, 30),
      DateTime(2026, 7, 5),
      day(6),
      day(8),
      day(12),
    ]) {
      await record(db, jogging, d, 20);
    }
    expect((await game()).profiles[jogging]!.streak, 2);
    await db.deleteSession((await db.watchSessions(jogging).first).first.id);
    // The last full week now misses its target.
    final state = (await game()).profiles[jogging]!;
    expect((state.streak, state.bestStreak), (0, 1));
  });

  test('office leave lowers the week, a full week off is skipped', () async {
    for (final d in [DateTime(2026, 6, 29), DateTime(2026, 6, 30)]) {
      await record(db, office, d, 480);
    }
    for (final d in [1, 2, 3]) {
      await db.markDay(office, day(d), DayType.leave);
    }
    for (final d in [6, 7, 8, 9, 10]) {
      await db.markDay(office, day(d), DayType.holiday);
    }
    final state = (await game()).profiles[office]!;
    expect(state.streak, 1);
    expect((state.weekDays, state.weekTarget), (0, 5));
  });

  test('quests pay 50 XP and are taken back when a session goes', () async {
    // Long enough for any quest that one session can finish.
    var quests = 0;
    for (var d = 1; d <= 14; d++) {
      await record(db, jogging, day(d), 40);
      final quest = DailyQuest.on(day(d));
      if (quest != DailyQuest.twoSessions && quest != DailyQuest.twoProfiles) {
        quests++;
      }
    }
    final full = await game();
    expect(full.questsDone, greaterThanOrEqualTo(quests));
    expect(full.xp, full.questsDone * 50 + full.profiles[jogging]!.xp);
    for (final s in await db.watchSessions(jogging).first) {
      await db.deleteSession(s.id);
    }
    expect((await game()).xp, 0);
  });

  test('badges stay after the sessions behind them are deleted', () async {
    final run = await record(db, jogging, day(13), 40, metres: 5200);
    expect(
      badgesFor(await game(), finishedCourse: false),
      containsAll([Badge.firstStep, Badge.run5k]),
    );
    await db.addBadges([Badge.run5k.name], now);
    await db.addBadges([Badge.run5k.name], now);
    await db.deleteSession(run.id);
    expect((await db.watchRecords().first).badges.keys, [Badge.run5k.name]);
  });

  test('only beating an earlier record counts as a new one', () async {
    await record(db, jogging, day(13), 20, metres: 3000);
    final first = Bests.of(jogging, await db.watchSessions(jogging).first);
    expect(first.beats(Bests.of(jogging, const [])), isFalse);
    await record(db, jogging, day(14), 15, metres: 3500);
    final second = Bests.of(jogging, await db.watchSessions(jogging).first);
    expect(second.beats(first), isTrue);
    expect((second.metres, second.time), (3500, 20 * 60));
  });

  test('the mascot follows what happened', () {
    Mood mood({bool running = false, bool week = false, DateTime? last}) =>
        moodFor(
          running: running,
          paused: false,
          weekDone: week,
          lastActive: last,
          now: now,
        );
    expect(mood(running: true), Mood.running);
    expect(mood(), Mood.idle);
    expect(mood(last: day(15)), Mood.done);
    expect(mood(last: day(15), week: true), Mood.happy);
    expect(mood(last: day(12)), Mood.idle);
    expect(mood(last: day(11)), Mood.sleeping);
  });
}
