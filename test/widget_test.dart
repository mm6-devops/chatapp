// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chatapp/Services/auth/login_or_register.dart';

void main() {
  testWidgets('Register now opens the registration page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginOrRegister()));

    expect(find.text("Welcome back, you've been missed!"), findsOneWidget);

    await tester.tap(find.text('Register now'));
    await tester.pumpAndSettle();

    expect(find.text("Let's create an account for you"), findsOneWidget);
  });
}
