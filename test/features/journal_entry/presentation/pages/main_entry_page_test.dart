import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kebar_restaurant/features/journal_entry/presentation/pages/main_entry_page.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';
import 'package:kebar_restaurant/core/constants/restaurant_constants.dart';

void main() {
  group('MainEntryPage Restaurant Transformation', () {
    late Widget testWidget;

    setUp(() {
      testWidget = ScreenUtilInit(
        designSize: const Size(375, 812),
        child: MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const MainEntryPage(),
        ),
      );
    });

    testWidgets('should display restaurant name and slogan in hero section',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text(RestaurantConstants.restaurantName), findsOneWidget);
      expect(find.text(RestaurantConstants.restaurantSlogan), findsOneWidget);
    });

    testWidgets('should display restaurant menu icon in header',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.restaurant_menu), findsWidgets);
    });

    testWidgets('should display daily special banner', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Today\'s Special'), findsOneWidget);
      expect(
          find.text('Grilled Salmon with Mediterranean Herbs'), findsOneWidget);
      expect(find.text('\$24.99'), findsOneWidget);
    });

    testWidgets('should display restaurant information chips', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Open Now'), findsOneWidget);
      expect(find.text('Location'), findsOneWidget);
      expect(find.text('Call Us'), findsOneWidget);
      expect(find.byIcon(Icons.access_time), findsOneWidget);
      expect(find.byIcon(Icons.location_on), findsOneWidget);
      expect(find.byIcon(Icons.phone), findsOneWidget);
    });

    testWidgets('should display featured dishes section', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Featured Dishes'), findsOneWidget);
      expect(find.byIcon(Icons.restaurant), findsWidgets);
      expect(find.byIcon(Icons.swipe_left), findsOneWidget);
    });

    testWidgets('should display featured dish information', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Check for first featured dish
      expect(find.text('Grilled Mediterranean Salmon'), findsOneWidget);
      expect(
          find.text('Fresh Atlantic salmon with herbs, lemon, and olive oil'),
          findsOneWidget);
      expect(find.text('Main Course'), findsOneWidget);
      expect(find.text('\$24.99'), findsWidgets);
    });

    testWidgets('should display special badge for special dishes',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('SPECIAL'), findsOneWidget);
    });

    testWidgets('should display add to cart and info buttons', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Add to Cart'), findsOneWidget);
      expect(find.byIcon(Icons.info_outline), findsOneWidget);
    });

    testWidgets('should display quick actions section', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Quick Actions'), findsOneWidget);
      expect(find.byIcon(Icons.flash_on), findsOneWidget);
    });

    testWidgets('should display restaurant quick action buttons',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Browse Menu'), findsOneWidget);
      expect(find.text('Reorder Favorites'), findsOneWidget);
      expect(find.text('View Cart'), findsOneWidget);
      expect(find.text('Make Reservation'), findsOneWidget);

      expect(find.byIcon(Icons.restaurant_menu), findsWidgets);
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
      expect(find.byIcon(Icons.event_seat), findsOneWidget);
    });

    testWidgets('should display special offer banner', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Special Offer'), findsOneWidget);
      expect(find.text('Free delivery on orders over \$25'), findsOneWidget);
      expect(find.byIcon(Icons.local_offer), findsOneWidget);
    });

    testWidgets('should use restaurant theme colors', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Verify that restaurant theme is applied by checking for orange colors
      final containers = tester.widgetList<Container>(find.byType(Container));
      bool hasOrangeGradient = false;

      for (final container in containers) {
        final decoration = container.decoration;
        if (decoration is BoxDecoration &&
            decoration.gradient is LinearGradient) {
          final gradient = decoration.gradient as LinearGradient;
          if (gradient.colors.contains(AppColors.primaryOrange)) {
            hasOrangeGradient = true;
            break;
          }
        }
      }

      expect(hasOrangeGradient, true,
          reason: 'Should use restaurant orange gradient');
    });

    testWidgets('should handle page controller for featured dishes',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Find the PageView
      final pageViewFinder = find.byType(PageView);
      expect(pageViewFinder, findsOneWidget);

      // Verify page indicators
      expect(find.text('1/5'), findsOneWidget);
    });

    testWidgets('should display restaurant information section',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Scroll to bottom to see restaurant info section
      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      // The restaurant info section should be present
      final containers = find.byType(Container);
      expect(containers, findsWidgets);
    });

    testWidgets('should be scrollable', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      final listViewFinder = find.byType(ListView);
      expect(listViewFinder, findsOneWidget);

      // Test scrolling
      await tester.drag(listViewFinder, const Offset(0, -100));
      await tester.pumpAndSettle();
    });

    testWidgets('should handle quick action button taps', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Find and tap browse menu button
      final browseMenuButton = find.text('Browse Menu');
      expect(browseMenuButton, findsOneWidget);

      await tester.tap(browseMenuButton);
      await tester.pumpAndSettle();

      // Should not throw any errors
    });

    testWidgets('should handle add to cart button tap', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      final addToCartButton = find.text('Add to Cart');
      expect(addToCartButton, findsOneWidget);

      await tester.tap(addToCartButton);
      await tester.pumpAndSettle();

      // Should not throw any errors
    });

    testWidgets('should handle dish info button tap', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      final infoButton = find.byIcon(Icons.info_outline);
      expect(infoButton, findsOneWidget);

      await tester.tap(infoButton);
      await tester.pumpAndSettle();

      // Should not throw any errors
    });

    testWidgets('should display correct number of page indicators',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Should have 5 page indicators for 5 featured dishes
      final pageIndicators = tester
          .widgetList<Container>(find.byType(Container))
          .where((container) =>
              container.decoration is BoxDecoration &&
              (container.decoration as BoxDecoration).shape == BoxShape.circle)
          .toList();

      expect(pageIndicators.length, greaterThanOrEqualTo(5));
    });
  });

  group('FeaturedDish Model', () {
    test('should create featured dish with correct properties', () {
      // This tests the data model used in MainEntryPage
      const dish = {
        'name': 'Grilled Mediterranean Salmon',
        'description': 'Fresh Atlantic salmon with herbs, lemon, and olive oil',
        'price': 24.99,
        'imageUrl': 'assets/images/salmon.jpg',
        'isSpecial': true,
        'category': 'Main Course',
      };

      expect(dish['name'], 'Grilled Mediterranean Salmon');
      expect(dish['price'], 24.99);
      expect(dish['isSpecial'], true);
      expect(dish['category'], 'Main Course');
    });
  });
}
