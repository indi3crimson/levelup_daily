import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('the last button of a sheet or page clears the system bar', (
    tester,
  ) async {
    await pumpApp(tester, memoryDatabase());
    // A Pixel with three-button navigation: 48 of 800 points are covered.
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..padding = const FakeViewPadding(top: 72, bottom: 144)
      ..viewPadding = const FakeViewPadding(top: 72, bottom: 144);
    await tester.pumpAndSettle();
    void expectClear(String label) => expect(
      tester.getRect(find.text(label)).bottom,
      lessThanOrEqualTo(800 - 48),
      reason: label,
    );

    await tester.tap(find.text('Any Sports'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Start'));
    await tester.pump();
    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.ensureVisible(find.text('Finish'));
    await tester.pump();
    await tester.tap(find.text('Finish'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expectClear('Discard session');
    await tester.tap(find.text('Discard session'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    // Backing out keeps the session.
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Keep going'), findsOneWidget);
    await tester.tap(find.text('Discard session'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.widgetWithText(TextButton, 'Discard'));
    await tester.pumpAndSettle();
    expect(find.text('Discard session'), findsNothing);
    expect(find.text('No sessions yet'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).last, const Offset(0, -3000));
    await tester.pumpAndSettle();
    expectClear('Save');
    await closeApp(tester);
  });
}
