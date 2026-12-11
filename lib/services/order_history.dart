import '../models/order.dart';

class OrderHistory {
  OrderHistory._();

  static final List<Order> _orders = [];

  static List<Order> get orders => List.unmodifiable(_orders);

  static void add(Order order) => _orders.insert(0, order);

  static void clear() => _orders.clear();
}
