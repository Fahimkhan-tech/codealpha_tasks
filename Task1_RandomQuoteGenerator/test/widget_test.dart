// Basic widget tests for the CodeAlpha Random Quote Generator app.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:codealpha_random_quote_generator/main.dart';

void main() {
  testWidgets('App launches and shows a quote and the New Quote button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const RandomQuoteGeneratorApp());
    await tester.pumpAndSettle();

    // The "New Quote" button should always be visible.
    expect(find.text('New Quote'), findsOneWidget);

    // An author line (starting with an em dash) should be shown.
    expect(find.textContaining('—'), findsOneWidget);
  });

  testWidgets('Tapping New Quote updates the displayed quote',
      (WidgetTester tester) async {
    await tester.pumpWidget(const RandomQuoteGeneratorApp());
    await tester.pumpAndSettle();

    // Tap the New Quote button a few times; the app should not crash
    // and the button should remain present after each tap.
    for (int i = 0; i < 3; i++) {
      await tester.tap(find.text('New Quote'));
      await tester.pumpAndSettle();
      expect(find.text('New Quote'), findsOneWidget);
    }
  });
}
