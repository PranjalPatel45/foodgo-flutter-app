import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';
import '../models/food_item.dart';

class FoodCard extends StatelessWidget {
  const FoodCard({
    super.key,
    required this.item,
    required this.isFavourite,
    required this.onFavouriteTap,
    required this.onTap,
  });

  final FoodItem item;
  final bool isFavourite;
  final VoidCallback onFavouriteTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = GoogleFonts.roboto(fontSize: 16, color: AppColors.textDark);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [AppColors.cardShadow],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 4, 4),
            child: _buildContent(text),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(TextStyle text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: Hero(
              tag: 'food-${item.id}',
              child: Image.asset(item.image, fit: BoxFit.contain),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          item.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(
          item.subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text,
        ),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: AppColors.star, size: 20),
            const SizedBox(width: 4),
            Text(
              item.rating.toStringAsFixed(1),
              style: text.copyWith(fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            IconButton(
              onPressed: onFavouriteTap,
              tooltip: isFavourite
                  ? 'Remove from favourites'
                  : 'Add to favourites',
              icon: Icon(
                isFavourite ? Icons.favorite : Icons.favorite_border,
                color: isFavourite ? AppColors.primary : AppColors.textDark,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
