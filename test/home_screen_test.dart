import 'package:demo_project/data/food_data.dart';
import 'package:demo_project/screens/home_screen.dart';
import 'package:demo_project/screens/login_screen.dart';
import 'package:demo_project/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('FoodData.filter', () {
    test('All returns every item', () {
      expect(FoodData.filter(category: 'All'), hasLength(4));
    });
    test('category narrows the list', () {
      expect(FoodData.filter(category: 'Combos'), hasLength(2));
    });
    test('search matches subtitle, ignoring case', () {
      final result = FoodData.filter(category: 'All', query: 'VEGGIE');
      expect(result.single.subtitle, 'Veggie Burger');
    });
  });

  testWidgets('search with no match shows empty message', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    expect(find.text('Wendy\'s Burger'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'pizza');
    await tester.pump();

    expect(find.text('No food found'), findsOneWidget);
  });

  testWidgets('heart toggles favourite', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });

  testWidgets('liked burger shows on the Favourites tab', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byTooltip('Favourites'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No favourites yet'), findsOneWidget);

    await tester.tap(find.byTooltip('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add to favourites').at(1));
    await tester.pump();

    await tester.tap(find.byTooltip('Favourites'));
    await tester.pumpAndSettle();
    expect(find.text('Veggie Burger'), findsOneWidget);
    expect(find.text("Wendy's Burger"), findsNothing);

    await tester.tap(find.byTooltip('Remove from favourites'));
    await tester.pump();
    expect(find.textContaining('No favourites yet'), findsOneWidget);
  });

  testWidgets('successful login opens Home', (tester) async {
    final service = AuthService(
      client: MockClient(
        (_) async => http.Response('{"user":{"name":"Asha"}}', 200),
      ),
    );
    await tester.pumpWidget(
      MaterialApp(home: LoginScreen(authService: service)),
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'a@b.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret1');
    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
    expect(find.text('Welcome back, Asha!'), findsOneWidget);
  });
}
