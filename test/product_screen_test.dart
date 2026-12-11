import 'package:demo_project/data/food_data.dart';
import 'package:demo_project/screens/home_screen.dart';
import 'package:demo_project/screens/product_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('tapping a card opens its detail screen', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.text('Veggie Burger'));
    await tester.pumpAndSettle();

    expect(find.byType(ProductScreen), findsOneWidget);
    expect(find.text('Hamburger Veggie Burger'), findsOneWidget);
    expect(find.text('14 mins'), findsOneWidget);
  });

  testWidgets('portion buttons update count and total price', (tester) async {
    final cheeseburger = FoodData.items.first;
    await tester.pumpWidget(
      MaterialApp(home: ProductScreen(item: cheeseburger)),
    );

    expect(find.text('1'), findsOneWidget);
    expect(find.text('\$4.12'), findsOneWidget);

    await tester.ensureVisible(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
    expect(find.text('\$8.24'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('1'), findsOneWidget, reason: 'cannot go below 1');
  });
}
