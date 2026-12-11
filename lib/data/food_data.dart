import '../models/food_item.dart';

class FoodData {
  FoodData._();

  static const all = 'All';
  static const categories = [all, 'Combos', 'Sliders', 'Classic'];

  static const items = [
    FoodItem(
      id: 'cheeseburger',
      title: 'Cheeseburger',
      subtitle: "Wendy's Burger",
      image: 'assets/img/image 6.png',
      rating: 4.9,
      category: 'Classic',
      deliveryMinutes: 26,
      priceCents: 412,
      description:
          "The Cheeseburger Wendy's Burger is a classic fast food burger that "
          'packs a punch of flavor in every bite. Made with a juicy beef patty '
          "cooked to perfection, it's topped with melted American cheese, "
          'crispy lettuce, ripe tomato, and crunchy pickles.',
    ),
    FoodItem(
      id: 'veggie',
      title: 'Hamburger',
      subtitle: 'Veggie Burger',
      image: 'assets/img/image 5.png',
      rating: 4.8,
      category: 'Sliders',
      deliveryMinutes: 14,
      priceCents: 999,
      description:
          'Enjoy our delicious Hamburger Veggie Burger, made with a savory '
          'blend of fresh vegetables and herbs, topped with crisp lettuce, '
          'juicy tomatoes, and tangy pickles, all served on a soft, toasted bun.',
    ),
    FoodItem(
      id: 'chicken',
      title: 'Hamburger',
      subtitle: 'Chicken Burger',
      image: 'assets/img/image 4.png',
      rating: 4.6,
      category: 'Combos',
      deliveryMinutes: 42,
      priceCents: 624,
      description:
          'Our chicken burger is a delicious and healthier alternative to '
          'traditional beef burgers, perfect for those looking for a lighter '
          'meal option. Try it today and experience the mouth-watering flavors '
          'of our Hamburger Chicken Burger!',
    ),
    FoodItem(
      id: 'fried-chicken',
      title: 'Hamburger',
      subtitle: 'Fried Chicken Burger',
      image: 'assets/img/image 3.png',
      rating: 4.5,
      category: 'Combos',
      detailName: 'Fried Chicken Burger',
      deliveryMinutes: 14,
      priceCents: 675,
      description:
          'Indulge in our crispy and savory Fried Chicken Burger, made with a '
          'juicy chicken patty, hand-breaded and deep-fried to perfection, '
          'served on a warm bun with lettuce, tomato, and a creamy sauce.',
    ),
  ];

  static List<FoodItem> filter({required String category, String query = ''}) {
    final q = query.trim().toLowerCase();
    return items.where((item) {
      final inCategory = category == all || item.category == category;
      final matches =
          q.isEmpty ||
          item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q);
      return inCategory && matches;
    }).toList();
  }
}
