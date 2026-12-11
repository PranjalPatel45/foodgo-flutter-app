import 'dart:convert';

import 'package:demo_project/screens/login_screen.dart';
import 'package:demo_project/screens/register_screen.dart';
import 'package:demo_project/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> tapButton(WidgetTester tester, String label) async {
    final button = find.widgetWithText(ElevatedButton, label);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  Future<void> fillForm(
    WidgetTester tester, {
    String confirm = 'secret1',
  }) async {
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Test User');
    await tester.enterText(fields.at(1), 'test@example.com');
    await tester.enterText(fields.at(2), '9876543210');
    await tester.enterText(fields.at(3), 'secret1');
    await tester.enterText(fields.at(4), confirm);
    await tester.ensureVisible(find.text('Female'));
    await tester.tap(find.text('Female'));
    await tester.pump();
  }

  testWidgets('empty form shows every error and makes no API call', (
    tester,
  ) async {
    var calls = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: RegisterScreen(
          authService: AuthService(
            client: MockClient((_) async {
              calls++;
              return http.Response('{}', 201);
            }),
          ),
        ),
      ),
    );

    await tapButton(tester, 'Sign up');

    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your mobile number'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
    expect(find.text('Please select your gender'), findsOneWidget);
    expect(calls, 0);
  });

  testWidgets('mismatched passwords are rejected', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
    await fillForm(tester, confirm: 'different');
    await tapButton(tester, 'Sign up');
    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('duplicate email shows the API error', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: RegisterScreen(
          authService: AuthService(
            client: MockClient(
              (_) async =>
                  http.Response('{"error":"Email already registered."}', 409),
            ),
          ),
        ),
      ),
    );

    await fillForm(tester);
    await tapButton(tester, 'Sign up');

    expect(find.text('Email already registered.'), findsOneWidget);
  });

  testWidgets('success sends all fields and returns to Login with email', (
    tester,
  ) async {
    late Map<String, dynamic> sent;
    final service = AuthService(
      client: MockClient((request) async {
        sent = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response('{"message":"ok"}', 201);
      }),
    );
    await tester.pumpWidget(
      MaterialApp(home: LoginScreen(authService: service)),
    );

    await tester.ensureVisible(find.text('Sign up'));
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterScreen), findsOneWidget);

    await fillForm(tester);
    await tapButton(tester, 'Sign up');

    expect(sent, {
      'name': 'Test User',
      'email': 'test@example.com',
      'password': 'secret1',
      'mobile': '9876543210',
      'gender': 'female',
    });
    expect(find.byType(RegisterScreen), findsNothing);
    expect(find.text('test@example.com'), findsOneWidget);
    expect(
      find.text('Account created! Please login to continue.'),
      findsOneWidget,
    );
  });
}
