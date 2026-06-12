import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:zepto_clone/main.dart';

void main() {
  testWidgets('opens the home page from login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Login or Signup'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('8 minutes'), findsOneWidget);
    expect(find.text('MEDICINE STORE'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
  });
}
