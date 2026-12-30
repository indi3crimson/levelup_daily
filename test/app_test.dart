import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('create a profile, record something and earn XP', (tester) async {
    final calls = await pumpApp(tester, memoryDatabase());
    await tester.tap(find.byTooltip('New profile'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Mouth organ');
    await tester.tap(find.text('Check-in'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('100 XP to level 2'), findsOneWidget);
    expect(find.text('0 of 3 days this week'), findsOneWidget);

    await tester.tap(find.text('Check in'));
    await tester.pumpAndSettle();
    expect(find.text('80 XP to level 2'), findsOneWidget);
    expect(find.text('1 of 3 days this week'), findsOneWidget);
    final widget = calls.lastWhere((c) => c.method == 'setWidget');
    expect((widget.arguments as Map)['done'], 1);

    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('First step'), findsOneWidget);
    expect(find.text('Mouth organ'), findsOneWidget);

    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('100 XP to level 2'), findsOneWidget);
    await closeApp(tester);
  });
}
