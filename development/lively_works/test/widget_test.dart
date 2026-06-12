import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lively_works/main.dart';

void main() {
  testWidgets('shows login options', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('LOGIN'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);

    final googleButton = tester.widget<InkWell>(
      find.byKey(const Key('google-sign-in-button')),
    );
    expect(googleButton.onTap, isNotNull);
  });
}
