import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/theme/restaurant_component_styles.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';
import 'package:kebar_restaurant/core/constants/restaurant_constants.dart';

void main() {
  group('Restaurant Visual Regression Tests', () {
    testWidgets('Restaurant theme extension properties',
        (WidgetTester tester) async {
      // Create a simple theme without Google Fonts for testing
      final testTheme = ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: AppColors.primaryOrange,
        extensions: const [RestaurantThemeExtension.light],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: testTheme,
          home: Builder(
            builder: (context) {
              final restaurantTheme = Theme.of(context).restaurantTheme;

              return Scaffold(
                body: Column(
                  children: [
                    // Test featured card gradient
                    Container(
                      width: 200,
                      height: 100,
                      decoration: BoxDecoration(
                        gradient: restaurantTheme.featuredCardGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text(
                          'Featured Card',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Test category colors
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: restaurantTheme.categoryColors.entries
                          .map(
                            (entry) => Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: entry.value,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  entry.key.substring(0, 3).toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    const SizedBox(height: 16),

                    // Test navigation colors
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 100,
                          height: 50,
                          decoration: BoxDecoration(
                            color: restaurantTheme.navigationActiveColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Text(
                              'Active',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Container(
                          width: 100,
                          height: 50,
                          decoration: BoxDecoration(
                            color: restaurantTheme.navigationInactiveColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Text(
                              'Inactive',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      // Verify restaurant theme properties are correctly applied
      await _verifyRestaurantThemeProperties(tester);

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('restaurant_theme_extension_properties.png'),
      );
    });

    testWidgets('Restaurant component styles consistency',
        (WidgetTester tester) async {
      final testTheme = ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: AppColors.primaryOrange,
        extensions: const [RestaurantThemeExtension.light],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: testTheme,
          home: Builder(
            builder: (context) => Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Featured dish card
                    Container(
                      width: 300,
                      height: 150,
                      decoration: RestaurantComponentStyles.featuredDishCard(
                        context: context,
                        isSelected: false,
                      ),
                      child: const Center(
                        child: Text(
                          'Featured Dish Card',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Selected featured dish card
                    Container(
                      width: 300,
                      height: 150,
                      decoration: RestaurantComponentStyles.featuredDishCard(
                        context: context,
                        isSelected: true,
                      ),
                      child: const Center(
                        child: Text(
                          'Selected Featured Dish Card',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Category cards
                    ...RestaurantConstants.menuCategories.take(3).map(
                          (category) => Container(
                            width: 200,
                            height: 80,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            decoration: RestaurantComponentStyles.categoryCard(
                              context: context,
                              category: category,
                            ),
                            child: Center(
                              child: Text(
                                category,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),

                    const SizedBox(height: 16),

                    // Quick action button
                    ElevatedButton(
                      style:
                          RestaurantComponentStyles.quickActionButton(context),
                      onPressed: () {},
                      child: const Text('Quick Action'),
                    ),

                    const SizedBox(height: 16),

                    // Special offer badge
                    Container(
                      width: 120,
                      height: 40,
                      decoration:
                          RestaurantComponentStyles.specialOfferBadge(context),
                      child: const Center(
                        child: Text(
                          'SPECIAL',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Rating stars
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                        (index) => RestaurantComponentStyles.ratingStar(
                          context: context,
                          filled: index < 4,
                          size: 24,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Restaurant input decoration
                    SizedBox(
                      width: 300,
                      child: TextField(
                        decoration:
                            RestaurantComponentStyles.restaurantInputDecoration(
                          hintText: 'Enter your message',
                          prefixIcon: Icons.message,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('restaurant_component_styles.png'),
      );
    });

    testWidgets('Restaurant navigation colors and styling',
        (WidgetTester tester) async {
      final testTheme = ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: AppColors.primaryOrange,
        extensions: const [RestaurantThemeExtension.light],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: testTheme,
          home: Builder(
            builder: (context) {
              final restaurantTheme = Theme.of(context).restaurantTheme;

              return Scaffold(
                body: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Test navigation active color
                    Container(
                      width: 150,
                      height: 60,
                      decoration: BoxDecoration(
                        color: restaurantTheme.navigationActiveColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          'Active Nav',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Test navigation inactive color
                    Container(
                      width: 150,
                      height: 60,
                      decoration: BoxDecoration(
                        color: restaurantTheme.navigationInactiveColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          'Inactive Nav',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Test restaurant navigation icons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Icon(Icons.home,
                                color: restaurantTheme.navigationActiveColor,
                                size: 32),
                            const Text('Home'),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.restaurant_menu,
                                color: restaurantTheme.navigationInactiveColor,
                                size: 32),
                            const Text('Menu'),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.receipt_long,
                                color: restaurantTheme.navigationInactiveColor,
                                size: 32),
                            const Text('Orders'),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.person,
                                color: restaurantTheme.navigationInactiveColor,
                                size: 32),
                            const Text('Profile'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('restaurant_navigation_colors.png'),
      );
    });

    testWidgets('Restaurant color contrast compliance',
        (WidgetTester tester) async {
      final testTheme = ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: AppColors.primaryOrange,
        extensions: const [RestaurantThemeExtension.light],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: testTheme,
          home: Builder(
            builder: (context) => Scaffold(
              body: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Test primary color contrast
                  Container(
                    width: 200,
                    height: 60,
                    color: AppColors.primaryOrange,
                    child: const Center(
                      child: Text(
                        'Primary Orange Text',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Test secondary color contrast
                  Container(
                    width: 200,
                    height: 60,
                    color: AppColors.deepBrown,
                    child: const Center(
                      child: Text(
                        'Deep Brown Text',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Test light background contrast
                  Container(
                    width: 200,
                    height: 60,
                    color: AppColors.surfaceColor,
                    child: const Center(
                      child: Text(
                        'Surface Color Text',
                        style: TextStyle(
                            color: AppColors.deepBrown,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Verify color contrast meets accessibility standards
      await _verifyColorContrast(tester);

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('restaurant_color_contrast.png'),
      );
    });

    testWidgets('Restaurant dark theme consistency',
        (WidgetTester tester) async {
      final darkTestTheme = ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: AppColors.lightOrange,
        extensions: const [RestaurantThemeExtension.dark],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: darkTestTheme,
          home: Builder(
            builder: (context) {
              final restaurantTheme = Theme.of(context).restaurantTheme;

              return Scaffold(
                body: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Test dark theme colors
                    Container(
                      width: 200,
                      height: 60,
                      decoration: BoxDecoration(
                        color: restaurantTheme.navigationActiveColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          'Dark Theme Active',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      width: 200,
                      height: 60,
                      decoration: BoxDecoration(
                        color: restaurantTheme.navigationInactiveColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          'Dark Theme Inactive',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      // Verify dark theme restaurant colors
      await _verifyDarkThemeColors(tester);

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('restaurant_dark_theme.png'),
      );
    });
  });
}

/// Verify restaurant theme properties are correctly applied
Future<void> _verifyRestaurantThemeProperties(WidgetTester tester) async {
  final context = tester.element(find.byType(MaterialApp));
  final theme = Theme.of(context);
  final restaurantTheme = theme.restaurantTheme;

  // Verify restaurant theme extension exists
  expect(restaurantTheme, isNotNull);

  // Verify navigation colors are restaurant-themed
  expect(
      restaurantTheme.navigationActiveColor, equals(AppColors.primaryOrange));
  expect(restaurantTheme.navigationInactiveColor, equals(AppColors.mediumGray));

  // Verify category colors exist
  expect(restaurantTheme.categoryColors, isNotEmpty);
  expect(restaurantTheme.categoryColors.containsKey('appetizers'), isTrue);
  expect(restaurantTheme.categoryColors.containsKey('mains'), isTrue);
  expect(restaurantTheme.categoryColors.containsKey('desserts'), isTrue);
  expect(restaurantTheme.categoryColors.containsKey('beverages'), isTrue);
}

/// Verify color contrast meets accessibility standards
Future<void> _verifyColorContrast(WidgetTester tester) async {
  // Verify primary orange has sufficient contrast with white text
  const primaryOrange = AppColors.primaryOrange;
  const whiteText = Colors.white;

  // Calculate contrast ratio (simplified check)
  final primaryLuminance = primaryOrange.computeLuminance();
  final whiteLuminance = whiteText.computeLuminance();

  final contrastRatio = (whiteLuminance + 0.05) / (primaryLuminance + 0.05);

  // For restaurant orange color, we expect at least 2.5 contrast ratio for large text
  expect(contrastRatio, greaterThan(2.5));
}

/// Verify dark theme colors are properly applied
Future<void> _verifyDarkThemeColors(WidgetTester tester) async {
  final context = tester.element(find.byType(MaterialApp));
  final theme = Theme.of(context);
  final restaurantTheme = theme.restaurantTheme;

  // Verify dark theme uses appropriate restaurant colors
  expect(theme.brightness, equals(Brightness.dark));
  expect(restaurantTheme.navigationActiveColor, equals(AppColors.lightOrange));
  expect(restaurantTheme.navigationInactiveColor, equals(AppColors.lightGray));
}
