import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';

void main() {
  group('RestaurantThemeExtension', () {
    test('should create light theme with correct restaurant colors', () {
      const lightTheme = RestaurantThemeExtension.light;

      expect(lightTheme.navigationActiveColor, AppColors.primaryOrange);
      expect(lightTheme.navigationInactiveColor, AppColors.mediumGray);
      expect(lightTheme.quickActionButtonColor, AppColors.warmYellow);
      expect(lightTheme.specialOfferBadgeColor, AppColors.accentRed);
      expect(lightTheme.ratingStarColor, AppColors.warmYellow);
      expect(lightTheme.priceTextColor, AppColors.deepBrown);
    });

    test('should create dark theme with correct restaurant colors', () {
      const darkTheme = RestaurantThemeExtension.dark;

      expect(darkTheme.navigationActiveColor, AppColors.lightOrange);
      expect(darkTheme.navigationInactiveColor, AppColors.lightGray);
      expect(darkTheme.quickActionButtonColor, AppColors.warmYellow);
      expect(darkTheme.specialOfferBadgeColor, AppColors.accentRed);
      expect(darkTheme.ratingStarColor, AppColors.warmYellow);
      expect(darkTheme.priceTextColor, AppColors.surfaceColor);
    });

    test('should have correct category colors for restaurant menu', () {
      const lightTheme = RestaurantThemeExtension.light;

      expect(
          lightTheme.categoryColors['appetizers'], AppColors.appetizersColor);
      expect(lightTheme.categoryColors['mains'], AppColors.mainsColor);
      expect(lightTheme.categoryColors['desserts'], AppColors.dessertsColor);
      expect(lightTheme.categoryColors['beverages'], AppColors.beveragesColor);
    });

    test('should create proper gradients for restaurant UI', () {
      const lightTheme = RestaurantThemeExtension.light;

      expect(lightTheme.featuredCardGradient.colors, [
        AppColors.primaryOrange,
        AppColors.lightOrange,
      ]);

      expect(lightTheme.heroSectionGradient.colors, [
        AppColors.primaryOrange,
        AppColors.darkOrange,
      ]);
    });

    test('should create proper shadow for restaurant cards', () {
      const lightTheme = RestaurantThemeExtension.light;

      expect(lightTheme.restaurantCardShadow.color, const Color(0x1AFF6B35));
      expect(lightTheme.restaurantCardShadow.blurRadius, 12);
      expect(lightTheme.restaurantCardShadow.offset, const Offset(0, 4));
    });

    test('copyWith should update specified properties', () {
      const originalTheme = RestaurantThemeExtension.light;
      const newColor = Colors.red;

      final updatedTheme = originalTheme.copyWith(
        navigationActiveColor: newColor,
      );

      expect(updatedTheme.navigationActiveColor, newColor);
      expect(updatedTheme.navigationInactiveColor,
          originalTheme.navigationInactiveColor);
      expect(updatedTheme.quickActionButtonColor,
          originalTheme.quickActionButtonColor);
    });

    test('lerp should interpolate between themes correctly', () {
      const lightTheme = RestaurantThemeExtension.light;
      const darkTheme = RestaurantThemeExtension.dark;

      final interpolatedTheme = lightTheme.lerp(darkTheme, 0.5);

      // Should be halfway between light and dark theme colors
      expect(interpolatedTheme, isA<RestaurantThemeExtension>());
      expect(interpolatedTheme.navigationActiveColor,
          Color.lerp(AppColors.primaryOrange, AppColors.lightOrange, 0.5));
    });

    test('lerp should return original theme when other is null', () {
      const lightTheme = RestaurantThemeExtension.light;

      final result = lightTheme.lerp(null, 0.5);

      expect(result, lightTheme);
    });

    test('_lerpColorMap should interpolate color maps correctly', () {
      const theme = RestaurantThemeExtension.light;
      final mapA = {'test': Colors.red};
      final mapB = {'test': Colors.blue};

      // Using reflection to test private method through lerp
      final themeA = theme.copyWith(categoryColors: mapA);
      final themeB = theme.copyWith(categoryColors: mapB);

      final interpolated = themeA.lerp(themeB, 0.5);
      final resultColor = interpolated.categoryColors['test'];

      expect(resultColor, Color.lerp(Colors.red, Colors.blue, 0.5));
    });
  });

  group('RestaurantThemeExtensionGetter', () {
    testWidgets('should return light theme when no extension is set',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(),
          home: Builder(
            builder: (context) {
              final restaurantTheme = Theme.of(context).restaurantTheme;
              expect(restaurantTheme, RestaurantThemeExtension.light);
              return const SizedBox();
            },
          ),
        ),
      );
    });

    testWidgets('should return custom theme when extension is set',
        (tester) async {
      const customTheme = RestaurantThemeExtension.dark;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [customTheme],
          ),
          home: Builder(
            builder: (context) {
              final restaurantTheme = Theme.of(context).restaurantTheme;
              expect(restaurantTheme, customTheme);
              return const SizedBox();
            },
          ),
        ),
      );
    });
  });
}
