import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Restaurant-specific theme extension for Kebar Restaurant branding
@immutable
class RestaurantThemeExtension
    extends ThemeExtension<RestaurantThemeExtension> {
  const RestaurantThemeExtension({
    required this.featuredCardGradient,
    required this.categoryColors,
    required this.restaurantCardShadow,
    required this.navigationActiveColor,
    required this.navigationInactiveColor,
    required this.heroSectionGradient,
    required this.quickActionButtonColor,
    required this.specialOfferBadgeColor,
    required this.ratingStarColor,
    required this.priceTextColor,
  });

  /// Gradient for featured dish cards
  final LinearGradient featuredCardGradient;

  /// Colors for different restaurant categories
  final Map<String, Color> categoryColors;

  /// Shadow for restaurant cards
  final BoxShadow restaurantCardShadow;

  /// Active navigation item color
  final Color navigationActiveColor;

  /// Inactive navigation item color
  final Color navigationInactiveColor;

  /// Hero section background gradient
  final LinearGradient heroSectionGradient;

  /// Quick action button background color
  final Color quickActionButtonColor;

  /// Special offer badge color
  final Color specialOfferBadgeColor;

  /// Rating star color
  final Color ratingStarColor;

  /// Price text color
  final Color priceTextColor;

  @override
  RestaurantThemeExtension copyWith({
    LinearGradient? featuredCardGradient,
    Map<String, Color>? categoryColors,
    BoxShadow? restaurantCardShadow,
    Color? navigationActiveColor,
    Color? navigationInactiveColor,
    LinearGradient? heroSectionGradient,
    Color? quickActionButtonColor,
    Color? specialOfferBadgeColor,
    Color? ratingStarColor,
    Color? priceTextColor,
  }) {
    return RestaurantThemeExtension(
      featuredCardGradient: featuredCardGradient ?? this.featuredCardGradient,
      categoryColors: categoryColors ?? this.categoryColors,
      restaurantCardShadow: restaurantCardShadow ?? this.restaurantCardShadow,
      navigationActiveColor:
          navigationActiveColor ?? this.navigationActiveColor,
      navigationInactiveColor:
          navigationInactiveColor ?? this.navigationInactiveColor,
      heroSectionGradient: heroSectionGradient ?? this.heroSectionGradient,
      quickActionButtonColor:
          quickActionButtonColor ?? this.quickActionButtonColor,
      specialOfferBadgeColor:
          specialOfferBadgeColor ?? this.specialOfferBadgeColor,
      ratingStarColor: ratingStarColor ?? this.ratingStarColor,
      priceTextColor: priceTextColor ?? this.priceTextColor,
    );
  }

  @override
  RestaurantThemeExtension lerp(
    ThemeExtension<RestaurantThemeExtension>? other,
    double t,
  ) {
    if (other is! RestaurantThemeExtension) {
      return this;
    }
    return RestaurantThemeExtension(
      featuredCardGradient: LinearGradient.lerp(
              featuredCardGradient, other.featuredCardGradient, t) ??
          featuredCardGradient,
      categoryColors: _lerpColorMap(categoryColors, other.categoryColors, t),
      restaurantCardShadow:
          BoxShadow.lerp(restaurantCardShadow, other.restaurantCardShadow, t) ??
              restaurantCardShadow,
      navigationActiveColor:
          Color.lerp(navigationActiveColor, other.navigationActiveColor, t) ??
              navigationActiveColor,
      navigationInactiveColor: Color.lerp(
              navigationInactiveColor, other.navigationInactiveColor, t) ??
          navigationInactiveColor,
      heroSectionGradient: LinearGradient.lerp(
              heroSectionGradient, other.heroSectionGradient, t) ??
          heroSectionGradient,
      quickActionButtonColor:
          Color.lerp(quickActionButtonColor, other.quickActionButtonColor, t) ??
              quickActionButtonColor,
      specialOfferBadgeColor:
          Color.lerp(specialOfferBadgeColor, other.specialOfferBadgeColor, t) ??
              specialOfferBadgeColor,
      ratingStarColor: Color.lerp(ratingStarColor, other.ratingStarColor, t) ??
          ratingStarColor,
      priceTextColor:
          Color.lerp(priceTextColor, other.priceTextColor, t) ?? priceTextColor,
    );
  }

  Map<String, Color> _lerpColorMap(
      Map<String, Color> a, Map<String, Color> b, double t) {
    final result = <String, Color>{};
    final allKeys = {...a.keys, ...b.keys};

    for (final key in allKeys) {
      final colorA = a[key] ?? AppColors.primaryOrange;
      final colorB = b[key] ?? AppColors.primaryOrange;
      result[key] = Color.lerp(colorA, colorB, t) ?? colorA;
    }

    return result;
  }

  /// Light theme restaurant extension
  static const RestaurantThemeExtension light = RestaurantThemeExtension(
    featuredCardGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.primaryOrange,
        AppColors.lightOrange,
      ],
    ),
    categoryColors: {
      'appetizers': AppColors.appetizersColor,
      'mains': AppColors.mainsColor,
      'desserts': AppColors.dessertsColor,
      'beverages': AppColors.beveragesColor,
    },
    restaurantCardShadow: BoxShadow(
      color: Color(0x1AFF6B35),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
    navigationActiveColor: AppColors.primaryOrange,
    navigationInactiveColor: AppColors.mediumGray,
    heroSectionGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppColors.primaryOrange,
        AppColors.darkOrange,
      ],
    ),
    quickActionButtonColor: AppColors.warmYellow,
    specialOfferBadgeColor: AppColors.accentRed,
    ratingStarColor: AppColors.warmYellow,
    priceTextColor: AppColors.deepBrown,
  );

  /// Dark theme restaurant extension
  static const RestaurantThemeExtension dark = RestaurantThemeExtension(
    featuredCardGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.darkOrange,
        AppColors.primaryOrange,
      ],
    ),
    categoryColors: {
      'appetizers': AppColors.appetizersColor,
      'mains': AppColors.mainsColor,
      'desserts': AppColors.dessertsColor,
      'beverages': AppColors.beveragesColor,
    },
    restaurantCardShadow: BoxShadow(
      color: Color(0x33000000),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
    navigationActiveColor: AppColors.lightOrange,
    navigationInactiveColor: AppColors.lightGray,
    heroSectionGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppColors.darkOrange,
        AppColors.deepBrown,
      ],
    ),
    quickActionButtonColor: AppColors.warmYellow,
    specialOfferBadgeColor: AppColors.accentRed,
    ratingStarColor: AppColors.warmYellow,
    priceTextColor: AppColors.surfaceColor,
  );
}

/// Extension to easily access restaurant theme from BuildContext
extension RestaurantThemeExtensionGetter on ThemeData {
  RestaurantThemeExtension get restaurantTheme {
    return extension<RestaurantThemeExtension>() ??
        RestaurantThemeExtension.light;
  }
}
