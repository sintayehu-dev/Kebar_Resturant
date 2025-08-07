import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'restaurant_theme_extension.dart';

/// Utility class for restaurant-themed component styling
class RestaurantComponentStyles {
  RestaurantComponentStyles._();

  /// Card decoration for featured dishes
  static BoxDecoration featuredDishCard({
    required BuildContext context,
    bool isSelected = false,
  }) {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return BoxDecoration(
      gradient: restaurantTheme.featuredCardGradient,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        restaurantTheme.restaurantCardShadow,
        if (isSelected)
          BoxShadow(
            color: AppColors.primaryOrange.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
      ],
    );
  }

  /// Card decoration for menu categories
  static BoxDecoration categoryCard({
    required BuildContext context,
    required String category,
  }) {
    final restaurantTheme = Theme.of(context).restaurantTheme;
    final categoryColor =
        restaurantTheme.categoryColors[category.toLowerCase()] ??
            AppColors.primaryOrange;

    return BoxDecoration(
      color: categoryColor.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: categoryColor.withValues(alpha: 0.3),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: categoryColor.withValues(alpha: 0.1),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  /// Button style for quick actions
  static ButtonStyle quickActionButton(BuildContext context) {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return ElevatedButton.styleFrom(
      backgroundColor: restaurantTheme.quickActionButtonColor,
      foregroundColor: AppColors.deepBrown,
      elevation: 4,
      shadowColor: AppColors.primaryOrange.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    );
  }

  /// Text style for restaurant headings
  static TextStyle restaurantHeading(BuildContext context) {
    return Theme.of(context).textTheme.headlineMedium!.copyWith(
          color: AppColors.deepBrown,
          fontWeight: FontWeight.bold,
        );
  }

  /// Text style for dish names
  static TextStyle dishName(BuildContext context) {
    return Theme.of(context).textTheme.titleLarge!.copyWith(
          color: AppColors.deepBrown,
          fontWeight: FontWeight.w600,
        );
  }

  /// Text style for dish descriptions
  static TextStyle dishDescription(BuildContext context) {
    return Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: AppColors.darkGray,
          height: 1.4,
        );
  }

  /// Text style for prices
  static TextStyle priceText(BuildContext context) {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return Theme.of(context).textTheme.titleMedium!.copyWith(
          color: restaurantTheme.priceTextColor,
          fontWeight: FontWeight.bold,
        );
  }

  /// Decoration for special offer badges
  static BoxDecoration specialOfferBadge(BuildContext context) {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return BoxDecoration(
      color: restaurantTheme.specialOfferBadgeColor,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: restaurantTheme.specialOfferBadgeColor.withValues(alpha: 0.3),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  /// Input decoration for restaurant forms
  static InputDecoration restaurantInputDecoration({
    required String hintText,
    IconData? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      prefixIcon: prefixIcon != null
          ? Icon(
              prefixIcon,
              color: AppColors.primaryOrange,
              size: 20,
            )
          : null,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppColors.surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: AppColors.primaryOrange.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: AppColors.primaryOrange.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.primaryOrange,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.errorRed,
          width: 1,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }

  /// Gradient for hero sections
  static LinearGradient heroGradient(BuildContext context) {
    return Theme.of(context).restaurantTheme.heroSectionGradient;
  }

  /// Rating star widget
  static Widget ratingStar({
    required BuildContext context,
    required bool filled,
    double size = 16,
  }) {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return Icon(
      filled ? Icons.star : Icons.star_border,
      color: restaurantTheme.ratingStarColor,
      size: size,
    );
  }

  /// Navigation item styling
  static Color navigationItemColor({
    required BuildContext context,
    required bool isActive,
  }) {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return isActive
        ? restaurantTheme.navigationActiveColor
        : restaurantTheme.navigationInactiveColor;
  }

  /// Shimmer effect for loading states
  static BoxDecoration shimmerDecoration() {
    return BoxDecoration(
      color: AppColors.lightGray.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(8),
    );
  }

  /// Divider for restaurant sections
  static Widget restaurantDivider() {
    return Divider(
      color: AppColors.mediumGray.withValues(alpha: 0.3),
      thickness: 1,
      height: 24,
    );
  }
}
