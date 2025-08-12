import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:faith_login_web/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FaithLoginApp());

    // Verify that the app loads without errors
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
