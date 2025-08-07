import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kebar_restaurant/core/theme/restaurant_component_styles.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';

void main() {
  group('RestaurantComponentStyles', () {
    late Widget testWidget;

    setUp(() {
      testWidget = MaterialApp(
        theme: ThemeData(
          extensions: const [RestaurantThemeExtension.light],
        ),
        home: const Scaffold(body: SizedBox()),
      );
    });

    testWidgets('featuredDishCard should return correct decoration',
        (tester) async {
      late BoxDecoration decoration;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              decoration = RestaurantComponentStyles.featuredDishCard(
                context: context,
                isSelected: false,
              );
              return const SizedBox();
            },
          ),
        ),
      );

      expect(decoration.gradient, isA<LinearGradient>());
      expect(decoration.borderRadius, BorderRadius.circular(16));
      expect(decoration.boxShadow, isNotNull);
      expect(decoration.boxShadow!.length, 1);
    });

    testWidgets('featuredDishCard should add selection shadow when selected',
        (tester) async {
      late BoxDecoration decoration;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              decoration = RestaurantComponentStyles.featuredDishCard(
                context: context,
                isSelected: true,
              );
              return const SizedBox();
            },
          ),
        ),
      );

      expect(decoration.boxShadow!.length, 2);
      expect(decoration.boxShadow![1].color,
          AppColors.primaryOrange.withValues(alpha: 0.3));
    });

    testWidgets('categoryCard should return correct decoration for category',
        (tester) async {
      late BoxDecoration decoration;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              decoration = RestaurantComponentStyles.categoryCard(
                context: context,
                category: 'appetizers',
              );
              return const SizedBox();
            },
          ),
        ),
      );

      expect(
          decoration.color, AppColors.appetizersColor.withValues(alpha: 0.1));
      expect(decoration.borderRadius, BorderRadius.circular(12));
      expect(decoration.border, isA<Border>());
      expect(decoration.boxShadow, isNotNull);
    });

    testWidgets('categoryCard should use default color for unknown category',
        (tester) async {
      late BoxDecoration decoration;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              decoration = RestaurantComponentStyles.categoryCard(
                context: context,
                category: 'unknown',
              );
              return const SizedBox();
            },
          ),
        ),
      );

      expect(decoration.color, AppColors.primaryOrange.withValues(alpha: 0.1));
    });

    testWidgets('quickActionButton should return correct button style',
        (tester) async {
      late ButtonStyle buttonStyle;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              buttonStyle =
                  RestaurantComponentStyles.quickActionButton(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(buttonStyle.backgroundColor?.resolve({}), AppColors.warmYellow);
      expect(buttonStyle.foregroundColor?.resolve({}), AppColors.deepBrown);
      expect(buttonStyle.elevation?.resolve({}), 4);
    });

    testWidgets('restaurantHeading should return correct text style',
        (tester) async {
      late TextStyle textStyle;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              textStyle = RestaurantComponentStyles.restaurantHeading(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(textStyle.color, AppColors.deepBrown);
      expect(textStyle.fontWeight, FontWeight.bold);
    });

    testWidgets('dishName should return correct text style', (tester) async {
      late TextStyle textStyle;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              textStyle = RestaurantComponentStyles.dishName(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(textStyle.color, AppColors.deepBrown);
      expect(textStyle.fontWeight, FontWeight.w600);
    });

    testWidgets('dishDescription should return correct text style',
        (tester) async {
      late TextStyle textStyle;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              textStyle = RestaurantComponentStyles.dishDescription(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(textStyle.color, AppColors.darkGray);
      expect(textStyle.height, 1.4);
    });

    testWidgets('priceText should return correct text style', (tester) async {
      late TextStyle textStyle;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              textStyle = RestaurantComponentStyles.priceText(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(textStyle.color, AppColors.deepBrown);
      expect(textStyle.fontWeight, FontWeight.bold);
    });

    testWidgets('specialOfferBadge should return correct decoration',
        (tester) async {
      late BoxDecoration decoration;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              decoration = RestaurantComponentStyles.specialOfferBadge(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(decoration.color, AppColors.accentRed);
      expect(decoration.borderRadius, BorderRadius.circular(8));
      expect(decoration.boxShadow, isNotNull);
    });

    test('restaurantInputDecoration should return correct input decoration',
        () {
      final decoration = RestaurantComponentStyles.restaurantInputDecoration(
        hintText: 'Test hint',
        prefixIcon: Icons.restaurant,
      );

      expect(decoration.hintText, 'Test hint');
      expect(decoration.prefixIcon, isA<Icon>());
      expect(decoration.filled, true);
      expect(decoration.fillColor, AppColors.surfaceColor);
      expect(decoration.border, isA<OutlineInputBorder>());
    });

    testWidgets('heroGradient should return correct gradient', (tester) async {
      late LinearGradient gradient;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              gradient = RestaurantComponentStyles.heroGradient(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(gradient.colors, [AppColors.primaryOrange, AppColors.darkOrange]);
    });

    testWidgets('ratingStar should return correct widget for filled star',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              return RestaurantComponentStyles.ratingStar(
                context: context,
                filled: true,
                size: 20,
              );
            },
          ),
        ),
      );

      final iconFinder = find.byIcon(Icons.star);
      expect(iconFinder, findsOneWidget);

      final icon = tester.widget<Icon>(iconFinder);
      expect(icon.color, AppColors.warmYellow);
      expect(icon.size, 20);
    });

    testWidgets('ratingStar should return correct widget for empty star',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              return RestaurantComponentStyles.ratingStar(
                context: context,
                filled: false,
              );
            },
          ),
        ),
      );

      final iconFinder = find.byIcon(Icons.star_border);
      expect(iconFinder, findsOneWidget);
    });

    testWidgets('navigationItemColor should return active color when active',
        (tester) async {
      late Color color;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              color = RestaurantComponentStyles.navigationItemColor(
                context: context,
                isActive: true,
              );
              return const SizedBox();
            },
          ),
        ),
      );

      expect(color, AppColors.primaryOrange);
    });

    testWidgets(
        'navigationItemColor should return inactive color when inactive',
        (tester) async {
      late Color color;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(extensions: const [RestaurantThemeExtension.light]),
          home: Builder(
            builder: (context) {
              color = RestaurantComponentStyles.navigationItemColor(
                context: context,
                isActive: false,
              );
              return const SizedBox();
            },
          ),
        ),
      );

      expect(color, AppColors.mediumGray);
    });

    test('shimmerDecoration should return correct decoration', () {
      final decoration = RestaurantComponentStyles.shimmerDecoration();

      expect(decoration.color, AppColors.lightGray.withValues(alpha: 0.3));
      expect(decoration.borderRadius, BorderRadius.circular(8));
    });

    test('restaurantDivider should return correct divider', () {
      final divider = RestaurantComponentStyles.restaurantDivider();

      expect(divider, isA<Divider>());
      final dividerWidget = divider as Divider;
      expect(dividerWidget.color, AppColors.mediumGray.withValues(alpha: 0.3));
      expect(dividerWidget.thickness, 1);
      expect(dividerWidget.height, 24);
    });
  });
}
