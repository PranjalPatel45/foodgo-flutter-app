import 'package:demo_project/screens/login_screen.dart';
import 'package:demo_project/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pumpLogin(WidgetTester tester, AuthService service) async {
    await tester.pumpWidget(
      MaterialApp(home: LoginScreen(authService: service)),
    );
  }

  testWidgets('empty form shows validation errors and makes no API call', (
    tester,
  ) async {
    var calls = 0;
    await pumpLogin(
      tester,
      AuthService(
        client: MockClient((_) async {
          calls++;
          return http.Response('{}', 200);
        }),
      ),
    );

    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(
      find.text('Please enter your email or mobile number'),
      findsOneWidget,
    );
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(calls, 0);
  });

  testWidgets('wrong password shows the API error', (tester) async {
    await pumpLogin(
      tester,
      AuthService(
        client: MockClient(
          (_) async => http.Response('{"error":"Invalid credentials."}', 401),
        ),
      ),
    );

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'user@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong123');
    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid credentials.'), findsOneWidget);
  });
}
