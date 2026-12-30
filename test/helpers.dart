import 'package:drift/drift.dart' show DatabaseConnection, Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/app.dart';
import 'package:levelupdaily/data/database.dart';

AppDatabase memoryDatabase() => AppDatabase(
  DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true),
);

Future<Profile> profileOf(AppDatabase db, ProfileKind kind) async =>
    (await db.watchProfiles().first).all.firstWhere((p) => p.kind == kind);

Future<int> customProfile(AppDatabase db, Tracking tracking, {int? goal}) =>
    db.createProfile(
      ProfilesCompanion.insert(
        kind: ProfileKind.custom,
        name: Value(tracking.name),
        tracking: tracking,
        accent: 0xFF00B894,
        daysPerWeek: 3,
        goal: Value(goal),
      ),
    );

/// Records a finished session of [minutes] starting at [start].
Future<Session> record(
  AppDatabase db,
  int profileId,
  DateTime start,
  int minutes, {
  double? metres,
  int? steps,
}) => db
    .into(db.sessions)
    .insertReturning(
      SessionsCompanion.insert(
        profileId: profileId,
        startedAt: start,
        endedAt: Value(start.add(Duration(minutes: minutes))),
        metres: Value(metres),
        steps: Value(steps),
      ),
    );

/// Starts the app with the phone's native side stubbed out and animations
/// off. Returns every call it made, as `method` and arguments.
Future<List<MethodCall>> pumpApp(WidgetTester tester, AppDatabase db) async {
  final calls = <MethodCall>[];
  for (final name in ['levelup/tracking', 'levelup/device']) {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      MethodChannel(name),
      (call) async {
        calls.add(call);
        return call.method == 'trackPath' ? '/nowhere/${call.arguments}' : null;
      },
    );
  }
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  tester.view.physicalSize = const Size(1080, 4200);
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  addTearDown(db.close);
  await tester.pumpWidget(LevelUpApp(db: db));
  await tester.pumpAndSettle();
  return calls;
}

/// Lets drift's timers finish before the test ends.
Future<void> closeApp(WidgetTester tester) =>
    tester.pumpWidget(const SizedBox());
