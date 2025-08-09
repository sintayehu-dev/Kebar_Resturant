import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/restaurant_theme_extension.dart';

/// Horizontal scrollable category filter chips widget
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return Container(
      height: 50.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: AppSpacing.horizontalMd,
        itemCount: categories.length,
        separatorBuilder: (context, index) => SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return _CategoryChip(
            category: category,
            isSelected: isSelected,
            onTap: () => onCategorySelected(category),
            restaurantTheme: restaurantTheme,
            theme: theme,
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatefulWidget {
  const _CategoryChip({
    required this.category,
    required this.isSelected,
    required this.onTap,
    required this.restaurantTheme,
    required this.theme,
  });

  final String category;
  final bool isSelected;
  final VoidCallback onTap;
  final RestaurantThemeExtension restaurantTheme;
  final ThemeData theme;

  @override
  State<_CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<_CategoryChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<Color?> _colorAnimation;
  late Animation<Color?> _textColorAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _updateAnimations();
  }

  @override
  void didUpdateWidget(_CategoryChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isSelected != widget.isSelected) {
      _updateAnimations();
    }
  }

  void _updateAnimations() {
    final selectedColor = _getCategoryColor();
    final unselectedColor = AppColors.lightGray;
    final selectedTextColor = AppColors.white;
    final unselectedTextColor = AppColors.deepBrown;

    _colorAnimation = ColorTween(
      begin: widget.isSelected ? unselectedColor : selectedColor,
      end: widget.isSelected ? selectedColor : unselectedColor,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _textColorAnimation = ColorTween(
      begin: widget.isSelected ? unselectedTextColor : selectedTextColor,
      end: widget.isSelected ? selectedTextColor : unselectedTextColor,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    if (widget.isSelected) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _animationController.forward(),
      onTapUp: (_) => _animationController.reverse(),
      onTapCancel: () => _animationController.reverse(),
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: widget.isSelected
                    ? _getCategoryColor()
                    : AppColors.lightGray,
                borderRadius: AppRadius.chip,
                border: Border.all(
                  color: widget.isSelected
                      ? _getCategoryColor()
                      : AppColors.mediumGray.withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: widget.isSelected
                    ? [
                        BoxShadow(
                          color: _getCategoryColor().withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Category Icon
                  Icon(
                    _getCategoryIcon(),
                    size: 16.sp,
                    color: widget.isSelected
                        ? AppColors.white
                        : AppColors.deepBrown,
                  ),

                  SizedBox(width: AppSpacing.xs),

                  // Category Text
                  Text(
                    _getDisplayName(),
                    style: widget.theme.textTheme.labelMedium?.copyWith(
                      color: widget.isSelected
                          ? AppColors.white
                          : AppColors.deepBrown,
                      fontWeight:
                          widget.isSelected ? FontWeight.w600 : FontWeight.w500,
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

  Color _getCategoryColor() {
    final categoryLower = widget.category.toLowerCase();
    return widget.restaurantTheme.categoryColors[categoryLower] ??
        AppColors.primaryOrange;
  }

  IconData _getCategoryIcon() {
    final categoryLower = widget.category.toLowerCase();
    switch (categoryLower) {
      case 'all':
        return Icons.restaurant_menu;
      case 'appetizers':
        return Icons.local_dining;
      case 'mains':
      case 'main courses':
        return Icons.dinner_dining;
      case 'desserts':
        return Icons.cake;
      case 'beverages':
      case 'drinks':
        return Icons.local_cafe;
      case 'salads':
        return Icons.eco;
      case 'soups':
        return Icons.soup_kitchen;
      case 'pizza':
        return Icons.local_pizza;
      case 'burgers':
        return Icons.lunch_dining;
      case 'seafood':
        return Icons.set_meal;
      default:
        return Icons.restaurant;
    }
  }

  String _getDisplayName() {
    // Capitalize first letter of each word
    return widget.category
        .split(' ')
        .map((word) => word.isNotEmpty
            ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
            : word)
        .join(' ');
  }
}
