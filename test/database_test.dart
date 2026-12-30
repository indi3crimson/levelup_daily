import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/data/database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test(
    'a new install has the four predefined profiles, jogging active',
    () async {
      final list = await db.watchProfiles().first;
      expect(list.all.map((p) => p.kind), [
        ProfileKind.jogging,
        ProfileKind.cycling,
        ProfileKind.sports,
        ProfileKind.office,
      ]);
      expect(list.active.kind, ProfileKind.jogging);
    },
  );

  test(
    'activating a profile and changing its accent are both stored',
    () async {
      final office = (await db.watchProfiles().first).all.last;
      await db.activateProfile(office.id);
      await db.setAccent(office.id, 0xFF123456);

      final list = await db.watchProfiles().first;
      expect(list.active.id, office.id);
      expect(list.active.accent, 0xFF123456);
      expect(list.all.first.accent, isNot(0xFF123456));
    },
  );

  test('an unknown profile cannot become active', () async {
    await expectLater(db.activateProfile(999), throwsA(anything));
    expect((await db.watchProfiles().first).active.kind, ProfileKind.jogging);
  });

  test('days per week outside 1 to 7 is rejected', () async {
    for (final days in [0, 8]) {
      await expectLater(
        db
            .into(db.profiles)
            .insert(
              ProfilesCompanion.insert(
                kind: ProfileKind.custom,
                tracking: Tracking.timer,
                name: const Value('Reading'),
                accent: 0xFF000000,
                daysPerWeek: days,
              ),
            ),
        throwsA(anything),
      );
    }
  });
}
