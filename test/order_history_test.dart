import 'package:demo_project/data/food_data.dart';
import 'package:demo_project/screens/home_screen.dart';
import 'package:demo_project/screens/order_history_screen.dart';
import 'package:demo_project/screens/payment_screen.dart';
import 'package:demo_project/screens/profile_screen.dart';
import 'package:demo_project/services/order_history.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  tearDown(OrderHistory.clear);

  void phoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  test('formatOrderDate uses 12-hour time', () {
    expect(
      formatOrderDate(DateTime(2026, 12, 11, 13, 5)),
      '11 Dec 2026, 1:05 PM',
    );
    expect(
      formatOrderDate(DateTime(2026, 1, 2, 0, 30)),
      '2 Jan 2026, 12:30 AM',
    );
  });

  testWidgets('empty history shows a message', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: OrderHistoryScreen()));
    expect(find.text('No orders yet'), findsOneWidget);
  });

  testWidgets('Pay Now saves the order and it shows in Order history', (
    tester,
  ) async {
    phoneSize(tester);
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(
          MaterialPageRoute(
            builder: (_) => PaymentScreen(item: FoodData.items[1], portion: 2),
          ),
        );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pay Now'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Go Back'));
    await tester.pumpAndSettle();

    expect(OrderHistory.orders, hasLength(1));

    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Order history'));
    await tester.pumpAndSettle();

    expect(find.text('Hamburger Veggie Burger'), findsOneWidget);
    expect(find.text('Portion 2 · Credit card'), findsOneWidget);
    expect(find.text('\$21.78'), findsOneWidget);
    expect(find.text('Paid'), findsOneWidget);
  });
}
