import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/restaurant_theme_extension.dart';
import '../../../../core/di/dependancy_manager.dart';
import '../../../../core/presentation/animations/micro_interactions.dart';
import '../../application/bloc/menu_categories_bloc.dart';
import '../../domain/entities/menu_category.dart';

/// Horizontal scrollable category filter chips widget
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final Function(String) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MenuCategoriesBloc>()..add(const FetchMenuCategories()),
      child: _CategoryChipsContent(
        selectedCategory: selectedCategory,
        onCategorySelected: onCategorySelected,
      ),
    );
  }
}

class _CategoryChipsContent extends StatelessWidget {
  const _CategoryChipsContent({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final Function(String) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return BlocBuilder<MenuCategoriesBloc, MenuCategoriesState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Container(
            height: 50.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: AppSpacing.horizontalMd,
              itemCount: 4, // Show 4 shimmer chips while loading
              separatorBuilder: (context, index) => SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                return _ShimmerCategoryChip();
              },
            ),
          );
        }

        if (state.hasError) {
          return Container(
            height: 50.h,
            child: Center(
              child: Text(
                'Failed to load categories',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.errorRed,
                ),
              ),
            ),
          );
        }

        // Add "All" category at the beginning
        final allCategories = ['All', ...state.categories.map((cat) => cat.name)];
        
        return Container(
          height: 50.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: AppSpacing.horizontalMd,
            itemCount: allCategories.length,
            separatorBuilder: (context, index) => SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) {
              final category = allCategories[index];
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
      },
    );
  }
}

class _ShimmerCategoryChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MicroInteractions.shimmerLoading(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.chip,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 16.sp,
              height: 16.sp,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            SizedBox(width: AppSpacing.xs),
            Container(
              width: 60.w,
              height: 16.sp,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ],
        ),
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
      case 'lunch':
        return Icons.lunch_dining;
      case 'breakfast':
        return Icons.breakfast_dining;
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
