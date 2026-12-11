import 'food_item.dart';

class Order {
  const Order({
    required this.item,
    required this.portion,
    required this.totalCents,
    required this.paymentMethod,
    required this.placedAt,
  });

  final FoodItem item;
  final int portion;

  final int totalCents;

  final String paymentMethod;
  final DateTime placedAt;
}
