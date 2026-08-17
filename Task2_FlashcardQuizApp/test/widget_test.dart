// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:codealpha_flashcard_quiz_app/main.dart';

void main() {
  testWidgets('Flashcard app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlashcardQuizApp());
    await tester.pumpAndSettle();

    // Verify that the app launches showing the "Show Answer" button.
    expect(find.text('Show Answer'), findsOneWidget);
    expect(find.text('Hide Answer'), findsNothing);

    // Tap the "Show Answer" button and trigger a frame.
    await tester.tap(find.text('Show Answer'));
    await tester.pumpAndSettle();

    // Verify that it has flipped to "Hide Answer".
    expect(find.text('Show Answer'), findsNothing);
    expect(find.text('Hide Answer'), findsOneWidget);
  });
}