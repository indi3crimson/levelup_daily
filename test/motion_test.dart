import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/data/database.dart';
import 'package:levelupdaily/tracking/motion_log.dart';

/// One metre north, in degrees.
const metre = 1 / 111194.93;

String fix(int second, double metresNorth, {double accuracy = 5}) =>
    'L,${second * 1000},${12 + metresNorth * metre},77.0,$accuracy';

MotionLog logOf(List<String> lines, {double maxSpeed = 12, DateTime? until}) {
  final log = MotionLog(maxSpeed: maxSpeed, until: until);
  lines.forEach(log.add);
  return log;
}

void main() {
  test('a steady run adds up to the distance covered', () {
    final log = logOf(['S,0', for (var s = 0; s <= 100; s++) fix(s, s * 3)]);
    expect(log.metres, closeTo(300, 5));
    expect(log.isEstimated, isFalse);
  });

  test('GPS wander while standing still is not distance', () {
    final log = logOf([
      'S,0',
      for (var s = 0; s < 300; s++) fix(s, s.isEven ? 0 : 3.5),
      for (var s = 300; s < 400; s++) fix(s, s.isEven ? 0 : 9, accuracy: 25),
    ]);
    expect(log.metres, 0);
  });

  test('a wild jump and an inaccurate fix are both dropped', () {
    final log = logOf([
      'S,0',
      fix(0, 0),
      fix(5, 15),
      fix(6, 900),
      fix(7, 60, accuracy: 80),
      fix(10, 30),
    ]);
    expect(log.metres, closeTo(30, 0.5));
  });

  test('cycling speed is accepted for a ride but not for a jog', () {
    final lines = ['S,0', for (var s = 0; s <= 10; s++) fix(s, s * 20)];
    expect(logOf(lines, maxSpeed: 35).metres, closeTo(200, 1));
    expect(logOf(lines).metres, 0);
  });

  test('ground covered and steps taken during a pause are left out', () {
    final log = logOf([
      'S,0',
      'C,0,1000',
      fix(0, 0),
      fix(5, 15),
      'C,5000,1020',
      'S,600000',
      'C,600000,1500',
      fix(600, 1000),
      fix(605, 1015),
      'C,605000,1520',
    ]);
    expect(log.metres, closeTo(30, 0.5));
    expect(log.steps, 40);
    expect(log.segments, hasLength(2));
  });

  test('without location, distance is estimated from steps', () {
    final log = logOf(['S,0', 'C,0,500', 'C,9000,1500']);
    expect(log.steps, 1000);
    expect(log.metres, 800);
    expect(log.isEstimated, isTrue);
  });

  test('a phone reboot does not lose or invent steps', () {
    final log = logOf(['S,0', 'C,1,900', 'C,2,950', 'C,3,10', 'C,4,30']);
    expect(log.steps, 70);
  });

  test('damaged lines and readings after the finish are ignored', () {
    final log = logOf([
      'S,0',
      fix(0, 0),
      fix(5, 15),
      'L,6000,12.0',
      'L,x,y',
      '',
      'C,7000,',
      fix(20, 60),
    ], until: DateTime.fromMillisecondsSinceEpoch(10000));
    expect(log.metres, closeTo(15, 0.5));
  });

  test('finishing stores the movement and its route', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final jog = (await db.watchProfiles().first).active;
    final start = DateTime(2026, 3, 10, 7);
    final session = await db.startSession(jog, start);
    final log = logOf(['S,0', fix(0, 0), fix(5, 15), 'C,0,0', 'C,5000,20']);
    await db.finishSession(
      session,
      start.add(const Duration(minutes: 5)),
      motion: log,
    );

    final saved = (await db.watchSessions(jog.id).first).single;
    expect(saved.metres, closeTo(15, 0.5));
    expect((saved.steps, saved.metresEstimated), (20, false));
    final route = decodeRoute(await db.watchRoute(session.id).first);
    expect(route.single, hasLength(2));
    expect(route.single.last.lon, 77);

    await db.deleteSession(session.id);
    expect(await db.watchRoute(session.id).first, isEmpty);
  });

  test('standing still is left out, slow walking is not', () {
    // Metres moved east by each second. The person waits from 20 s to 80 s.
    String at(int s) => fix(
      s,
      s <= 20
          ? s * 3
          : s < 80
          ? 60
          : 60 + (s - 80) * 3,
    );
    final waited = logOf(['S,0', for (var s = 0; s <= 100; s++) at(s)]);
    expect(waited.stillSeconds, closeTo(60, 6));
    expect(waited.isStill, isFalse);

    final strolling = logOf([
      'S,0',
      for (var s = 0; s <= 100; s++) fix(s, s * 1.0),
    ]);
    expect(strolling.stillSeconds, 0);
  });

  test('steps without GPS movement are not standing still', () {
    final treadmill = logOf([
      'S,0',
      for (var s = 0; s <= 60; s++) ...[fix(s, 0), 'C,${s * 1000},${s * 2}'],
    ]);
    expect(treadmill.stillSeconds, 0);
  });

  test('auto-pause takes the wait out of the saved time', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final jog = (await db.watchProfiles().first).active;
    final session = await db.startSession(jog, DateTime(2026, 3, 10, 7));
    final log = logOf(['S,0', for (var s = 0; s <= 60; s++) fix(s, 0)]);
    await db.finishSession(
      session,
      session.startedAt.add(const Duration(minutes: 5)),
      motion: log,
      autoPause: true,
    );
    final saved = (await db.watchSessions(jog.id).first).single;
    expect(saved.elapsed(DateTime.now()).inSeconds, 300 - 60);
  });

  test('the fastest kilometre is found inside a longer run', () {
    // 1 km at 3 m/s, 1 km at 5 m/s, then 3 m/s again.
    var metres = 0.0;
    final log = logOf([
      'S,0',
      for (var s = 0; s <= 900; s++)
        fix(s, metres += s > 333 && s <= 533 ? 5 : 3),
    ]);
    expect(log.fastest(1000), closeTo(200, 3));
    expect(log.fastest(5000), isNull);
  });

  test('an empty route decodes to nothing', () {
    expect(decodeRoute(encodeRoute([])), isEmpty);
  });
}
