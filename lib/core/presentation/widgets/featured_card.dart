import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_radius.dart';
import '../../theme/restaurant_theme_extension.dart';
import '../../theme/app_colors.dart';
import 'restaurant_card.dart';

/// Featured card widget with gradient background for highlighting special items
class FeaturedCard extends StatelessWidget {
  const FeaturedCard({
    super.key,
    required this.child,
    this.onTap,
    this.isSelected = false,
    this.padding,
    this.margin,
    this.width,
    this.height,
  });

  final Widget child;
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

    return RestaurantCard(
      onTap: onTap,
      padding: padding,
      margin: margin,
      width: width,
      height: height,
      elevation: isSelected ? 6 : 3,
      gradient: restaurantTheme.featuredCardGradient,
      borderRadius: AppRadius.borderLg,
      shadowColor:
          isSelected ? AppColors.primaryOrange.withValues(alpha: 0.4) : null,
      border: isSelected
          ? Border.all(
              color: AppColors.primaryOrange.withValues(alpha: 0.6),
              width: 2.w,
            )
          : null,
      child: DefaultTextStyle(
        style: theme.textTheme.bodyMedium!.copyWith(
          color: AppColors.white,
        ),
        child: child,
      ),
    );
  }
}
