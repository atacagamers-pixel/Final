import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';

class CategoryFilter extends StatelessWidget {
  final String? activeCategory;
  final ValueChanged<String?> onSelected;

  const CategoryFilter({
    super.key,
    this.activeCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final cats = ['All', ...AppConstants.travelCategories.skip(1)];

    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final cat = cats[i];
          final isSelected = cat == 'All'
              ? activeCategory == null
              : activeCategory == cat;
          final emoji =
              AppConstants.categoryIcons[cat] ?? '🏷️';

          return GestureDetector(
            onTap: () => onSelected(cat == 'All' ? null : cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(
                    cat == 'All' ? 'All' : cat.replaceAll('-', ' '),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

