class FoodItem {
  const FoodItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.rating,
    required this.category,
    required this.description,
    required this.deliveryMinutes,
    required this.priceCents,
    this.detailName,
  });

  final String id;
  final String title;
  final String subtitle;
  final String image;
  final double rating;
  final String category;
  final String description;
  final int deliveryMinutes;

  final int priceCents;

  final String? detailName;

  String get fullName => detailName ?? '$title $subtitle';
}
