import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my/main.dart'; // 'my' is your app name

void main() {
  testWidgets('Simple User App Test', (WidgetTester tester) async {
    // 1. Build our app (using SimpleUserApp instead of UserProfileApp)
    await tester.pumpWidget(const MaterialApp(home: SimpleUserApp()));

    // 2. Look for the initial text we defined in main.dart
    expect(find.text('Loading...'), findsOneWidget);

    // 3. Look for our button
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}