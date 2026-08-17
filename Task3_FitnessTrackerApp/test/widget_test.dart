// Basic widget tests for the CodeAlpha Fitness Tracker app.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:codealpha_fitness_tracker_app/main.dart';

void main() {
  testWidgets('Dashboard launches and shows key sections',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FitnessTrackerApp());
    await tester.pumpAndSettle();

    // Weekly chart section.
    expect(find.text('This Week'), findsOneWidget);

    // Today's activities section.
    expect(find.text('Today\'s Activities'), findsOneWidget);

    // Log Activity button.
    expect(find.text('Log Activity'), findsOneWidget);
  });

  testWidgets('Tapping Log Activity opens the add entry form',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FitnessTrackerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log Activity'));
    await tester.pumpAndSettle();

    expect(find.text('Save Activity'), findsOneWidget);
  });
}
