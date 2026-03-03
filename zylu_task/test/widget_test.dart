import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:zylu_task/main.dart';

void main() {
  testWidgets('Employee list renders correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title is present
    expect(find.text('Employee List'), findsOneWidget);

    // Verify that cards are rendered
    expect(find.byType(Card), findsWidgets);

    // Verify that at least one flagged icon exists (based on static data)
    expect(find.byIcon(Icons.flag), findsWidgets);
  });
}
