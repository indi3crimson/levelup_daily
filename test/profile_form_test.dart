import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('a custom counter profile can be created and used', (
    tester,
  ) async {
    await pumpApp(tester, memoryDatabase());

    await tester.tap(find.byTooltip('New profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Counter'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).last, '0');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Give your profile a name.'), findsOneWidget);
    expect(find.text('Enter a whole number from 1 to 100000.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, '  Water  ');
    await tester.enterText(find.byType(TextFormField).last, '8');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Water'), findsNWidgets(2));
    expect(find.text('of 8 today'), findsOneWidget);

    await tester.tap(find.byTooltip('Add one'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);

    await closeApp(tester);
  });

  testWidgets('a predefined profile can get another emoji', (tester) async {
    await pumpApp(tester, memoryDatabase());
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Change emoji'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'x');
    await tester.pumpAndSettle();
    expect(find.text('Enter a single emoji.'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, '🐧');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    // In the strip and on the card.
    expect(find.text('🐧'), findsNWidgets(2));
    await closeApp(tester);
  });
}
