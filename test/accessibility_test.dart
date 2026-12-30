import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/dashboard/charts.dart';
import 'package:levelupdaily/l10n/app_localizations.dart';

import 'helpers.dart';

void main() {
  for (final (name, size, textScale, brightness) in [
    ('light', const Size(360, 800), 1.0, Brightness.light),
    ('dark', const Size(360, 800), 1.0, Brightness.dark),
    ('large text', const Size(360, 800), 2.0, Brightness.light),
    ('landscape', const Size(800, 360), 1.0, Brightness.light),
  ]) {
    testWidgets('the main screens are accessible: $name', (tester) async {
      final semantics = tester.ensureSemantics();
      final db = memoryDatabase();
      await tester.runAsync(() async {
        final jogging = await db.joggingProfile();
        final start = DateTime.now().subtract(const Duration(hours: 1));
        await record(db, jogging.id, start, 30, metres: 5000, steps: 6000);
      });
      await pumpApp(tester, db);
      tester.view.physicalSize = size * 3;
      tester.platformDispatcher
        ..textScaleFactorTestValue = textScale
        ..platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpAndSettle();

      // Text that runs off the screen fails the test by itself.
      Future<void> check() async {
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }

      final page = find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      );
      Future<void> checkWholePage() async {
        await check();
        for (var i = 0; i < 40; i++) {
          final position = tester.state<ScrollableState>(page.first).position;
          if (position.pixels >= position.maxScrollExtent) return;
          position.jumpTo(
            (position.pixels + 250).clamp(0, position.maxScrollExtent),
          );
          await tester.pumpAndSettle();
          await check();
        }
      }

      Future<void> open(Finder target) async {
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      await checkWholePage();
      await open(find.text('Office').first);
      await checkWholePage();
      await open(find.byTooltip('Edit profile'));
      await checkWholePage();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await open(find.text('Plan'));
      await checkWholePage();
      await open(find.text('Dashboard'));
      await checkWholePage();
      await open(find.byTooltip('Settings'));
      await checkWholePage();

      await closeApp(tester);
      semantics.dispose();
    });
  }

  testWidgets('profiles can be reordered without dragging', (tester) async {
    final db = memoryDatabase();
    await pumpApp(tester, db);
    Future<List<int>> order() async => [
      for (final p in (await db.watchProfiles().first).all) p.id,
    ];
    final before = (await tester.runAsync(order))!;
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byTooltip('Move later'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Move later'));
    await tester.pumpAndSettle();
    final after = (await tester.runAsync(order))!;
    expect(after, [before[1], before[0], ...before.skip(2)]);
    await closeApp(tester);
  });

  testWidgets('a thin bar can be picked by touch and by screen reader', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: BarChart(
            title: 'Minutes',
            values: [for (var i = 0; i < 31; i++) i.toDouble()],
            names: [for (var i = 0; i < 31; i++) 'Day ${i + 1}'],
            axisLabels: const ['1', '31'],
            format: (value) => '${value.round()}m',
          ),
        ),
      ),
    );
    final chart = find.bySemanticsLabel('Minutes').last;
    await tester.tapAt(tester.getTopLeft(chart) + const Offset(2, 20));
    await tester.pumpAndSettle();
    expect(find.text('Day 1: 0m'), findsOneWidget);
    tester.semantics.increase(find.semantics.byValue('Day 1: 0m'));
    await tester.pumpAndSettle();
    expect(find.text('Day 2: 1m'), findsOneWidget);
    semantics.dispose();
  });
}
