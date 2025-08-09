import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_radius.dart';
import '../../theme/restaurant_theme_extension.dart';
import '../../theme/app_colors.dart';
import 'restaurant_card.dart';

/// Category card widget for displaying menu categories with themed colors
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.child,
    required this.category,
    this.onTap,
    this.isSelected = false,
    this.padding,
    this.margin,
    this.width,
    this.height,
  });

  final Widget child;
  final String category;
  final VoidCallback? onTap;
  final bool isSelected;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    final categoryColor =
        restaurantTheme.categoryColors[category.toLowerCase()] ??
            AppColors.primaryOrange;

    return RestaurantCard(
      onTap: onTap,
      padding: padding ?? AppSpacing.paddingSm,
      margin: margin,
      width: width,
      height: height,
      elevation: isSelected ? 4 : 1,
      backgroundColor: isSelected
          ? categoryColor.withValues(alpha: 0.2)
          : categoryColor.withValues(alpha: 0.1),
      borderRadius: AppRadius.borderMd,
      border: Border.all(
        color:
            isSelected ? categoryColor : categoryColor.withValues(alpha: 0.3),
        width: isSelected ? 2.w : 1.w,
      ),
      shadowColor: isSelected ? categoryColor.withValues(alpha: 0.3) : null,
      child: DefaultTextStyle(
        style: theme.textTheme.bodyMedium!.copyWith(
          color: isSelected ? categoryColor : AppColors.deepBrown,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        ),
        child: child,
      ),
    );
  }
}
