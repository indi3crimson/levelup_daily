import 'package:drift/native.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/data/database.dart';
import 'package:levelupdaily/home/profile_strip.dart';
import 'package:levelupdaily/l10n/app_localizations.dart';

void main() {
  late List<String> events;

  Future<void> pump(WidgetTester tester) async {
    events = [];
    final db = AppDatabase(NativeDatabase.memory());
    final profiles = (await tester.runAsync(() async {
      final list = await db.watchProfiles().first;
      await db.close();
      return list;
    }))!;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: ProfileStrip(
            profiles: profiles,
            onSelect: (p) => events.add('select ${p.kind.name}'),
            onEdit: (p) => events.add('edit ${p.kind.name}'),
            onReorder: (ids) => events.add('order $ids'),
          ),
        ),
      ),
    );
  }

  testWidgets('one tap switches, a quick second tap edits', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Office'));
    expect(events, ['select office']);
    await tester.tap(find.text('Office'));
    expect(events, ['select office', 'edit office']);
  });

  testWidgets('quick taps on two profiles only switch', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Office'));
    await tester.tap(find.text('Jogging'));
    expect(events, ['select office', 'select jogging']);
  });

  testWidgets('hold and drag reorders without switching', (tester) async {
    await pump(tester);
    final drag = await tester.startGesture(
      tester.getCenter(find.text('Jogging')),
    );
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    for (var i = 0; i < 10; i++) {
      await drag.moveBy(const Offset(20, 0));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await drag.up();
    await tester.pumpAndSettle();
    expect(events, ['order [2, 3, 1, 4]']);
    expect(
      tester.getCenter(find.text('Jogging')).dx,
      greaterThan(tester.getCenter(find.text('Any Sports')).dx),
    );
  });
}
