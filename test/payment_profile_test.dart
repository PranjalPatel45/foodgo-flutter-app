import 'package:demo_project/core/money.dart';
import 'package:demo_project/data/food_data.dart';
import 'package:demo_project/screens/home_screen.dart';
import 'package:demo_project/screens/login_screen.dart';
import 'package:demo_project/screens/payment_screen.dart';
import 'package:demo_project/screens/profile_screen.dart';
import 'package:demo_project/services/user_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  tearDown(UserSession.clear);

  test('formatCents pads cents', () {
    expect(formatCents(1648), '\$16.48');
    expect(formatCents(30), '\$0.30');
    expect(formatCents(1850), '\$18.50');
  });

  testWidgets('payment total = order + taxes + delivery', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: PaymentScreen(item: FoodData.items.first, portion: 4)),
    );

    expect(find.text('\$16.48'), findsOneWidget);
    expect(find.text('\$0.30'), findsOneWidget);
    expect(find.text('\$1.50'), findsOneWidget);
    expect(find.text('\$18.28'), findsWidgets);
  });

  testWidgets('Pay Now shows success popup, Go Back returns to Home', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.push(
      MaterialPageRoute(
        builder: (_) => PaymentScreen(item: FoodData.items.first, portion: 1),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pay Now'));
    await tester.pumpAndSettle();
    expect(find.text('Success !'), findsOneWidget);

    await tester.tap(find.text('Go Back'));
    await tester.pumpAndSettle();
    expect(find.byType(PaymentScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('profile shows the logged-in user and logout clears it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    UserSession.name = 'Asha Rao';
    UserSession.email = 'asha@example.com';
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));

    expect(find.text('Asha Rao'), findsOneWidget);
    expect(find.text('asha@example.com'), findsOneWidget);

    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();

    expect(UserSession.isLoggedIn, isFalse);
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
