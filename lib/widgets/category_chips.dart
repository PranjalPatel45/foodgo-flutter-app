import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  final List<String> categories;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 5),
        clipBehavior: Clip.none,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selected;
          return Material(
            color: isSelected ? AppColors.primary : AppColors.chipGrey,
            borderRadius: BorderRadius.circular(20),
            elevation: isSelected ? 4 : 0,
            shadowColor: AppColors.primary.withValues(alpha: 0.5),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => onSelected(category),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Center(
                  child: Text(
                    category,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isSelected
                          ? FontWeight.w500
                          : FontWeight.w400,
                      color: isSelected ? Colors.white : AppColors.textGrey,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
