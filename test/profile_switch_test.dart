import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('switching profile changes the hero and the theme', (
    tester,
  ) async {
    await pumpApp(tester, memoryDatabase());
    expect(find.text('Jogging'), findsNWidgets(2));
    Color primary() =>
        Theme.of(tester.element(find.byTooltip('New profile')))
            .colorScheme
            .primary;
    final before = primary();

    await tester.tap(find.text('Bicycling'));
    await tester.pumpAndSettle();

    expect(find.text('Bicycling'), findsNWidgets(2));
    expect(primary(), isNot(before));

    await closeApp(tester);
  });
}
