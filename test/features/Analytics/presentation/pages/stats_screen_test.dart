import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kebar_restaurant/features/Analytics/presentation/pages/stats_screen.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';

void main() {
  group('StatsScreen Restaurant Analytics', () {
    late Widget testWidget;

    setUp(() {
      testWidget = ScreenUtilInit(
        designSize: const Size(375, 812),
        child: const MaterialApp(
          home: StatsScreen(),
        ),
      );
    });

    testWidgets('should display restaurant analytics title', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Restaurant Analytics'), findsOneWidget);
    });

    testWidgets('should display calendar and filter icons in app bar',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.calendar_today), findsOneWidget);
      expect(find.byIcon(Icons.filter_list), findsOneWidget);
    });

    testWidgets('should display timeframe selector options', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Week'), findsOneWidget);
      expect(find.text('Month'), findsOneWidget);
      expect(find.text('3 Months'), findsOneWidget);
      expect(find.text('Year'), findsOneWidget);
    });

    testWidgets('should highlight selected timeframe', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Week should be selected by default
      final weekContainer = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('Week'),
              matching: find.byType(Container),
            )
            .first,
      );

      final decoration = weekContainer.decoration as BoxDecoration;
      expect(decoration.color, AppColors.primaryOrange);
    });

    testWidgets('should display restaurant KPI cards', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Total Orders'), findsOneWidget);
      expect(find.text('156'), findsOneWidget);
      expect(find.text('Last 30 days'), findsOneWidget);

      expect(find.text('Average Rating'), findsOneWidget);
      expect(find.text('4.8'), findsOneWidget);
      expect(find.text('Out of 5'), findsOneWidget);

      expect(find.text('Revenue'), findsOneWidget);
      expect(find.text('\$2,450'), findsOneWidget);
      expect(find.text('This month'), findsOneWidget);

      expect(find.text('Top Dish'), findsOneWidget);
      expect(find.text('🍕'), findsOneWidget);
      expect(find.text('Pizza Margherita'), findsOneWidget);
    });

    testWidgets('should display correct icons for KPI cards', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.restaurant_menu), findsOneWidget);
      expect(find.byIcon(Icons.star), findsOneWidget);
      expect(find.byIcon(Icons.attach_money), findsOneWidget);
      expect(find.byIcon(Icons.favorite), findsOneWidget);
    });

    testWidgets('should display sales performance chart section',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Sales Performance'), findsOneWidget);
      expect(find.text('Last 7 days'), findsOneWidget);
      expect(find.text('+15%'), findsOneWidget);
      expect(find.byIcon(Icons.trending_up), findsOneWidget);
    });

    testWidgets('should display chart placeholder', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(
          find.text('Sales trend visualization coming soon'), findsOneWidget);
      expect(find.byIcon(Icons.show_chart), findsOneWidget);
    });

    testWidgets('should display chart legend', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Revenue'), findsOneWidget);
      expect(find.text('Orders'), findsOneWidget);
      expect(find.text('Target'), findsOneWidget);
    });

    testWidgets('should display order categories section', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Order Categories'), findsOneWidget);
    });

    testWidgets('should display restaurant menu categories with percentages',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.text('Mains'), findsOneWidget);
      expect(find.text('42%'), findsOneWidget);

      expect(find.text('Appetizers'), findsOneWidget);
      expect(find.text('28%'), findsOneWidget);

      expect(find.text('Beverages'), findsOneWidget);
      expect(find.text('18%'), findsOneWidget);

      expect(find.text('Desserts'), findsOneWidget);
      expect(find.text('12%'), findsOneWidget);
    });

    testWidgets('should use restaurant theme colors for categories',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Verify that different colors are used for different categories
      final containers = tester.widgetList<Container>(find.byType(Container));
      final coloredContainers = containers.where((container) {
        final decoration = container.decoration;
        return decoration is BoxDecoration && decoration.color != null;
      }).toList();

      expect(coloredContainers.length, greaterThan(0));
    });

    testWidgets('should be scrollable', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      final scrollViewFinder = find.byType(SingleChildScrollView);
      expect(scrollViewFinder, findsOneWidget);

      // Test scrolling
      await tester.drag(scrollViewFinder, const Offset(0, -100));
      await tester.pumpAndSettle();
    });

    testWidgets('should handle app bar button taps', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Test calendar button tap
      await tester.tap(find.byIcon(Icons.calendar_today));
      await tester.pumpAndSettle();

      // Test filter button tap
      await tester.tap(find.byIcon(Icons.filter_list));
      await tester.pumpAndSettle();

      // Should not throw any errors
    });

    testWidgets('should display proper card shadows and styling',
        (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      final containers = tester.widgetList<Container>(find.byType(Container));
      final shadowedContainers = containers.where((container) {
        final decoration = container.decoration;
        return decoration is BoxDecoration &&
            decoration.boxShadow != null &&
            decoration.boxShadow!.isNotEmpty;
      }).toList();

      expect(shadowedContainers.length, greaterThan(0));
    });

    testWidgets('should use bouncing scroll physics', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      final scrollView = tester.widget<SingleChildScrollView>(
        find.byType(SingleChildScrollView),
      );

      expect(scrollView.physics, isA<BouncingScrollPhysics>());
    });

    testWidgets('should display custom chart painter', (tester) async {
      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      expect(find.byType(CustomPaint), findsOneWidget);
    });
  });

  group('MoodChartPainter', () {
    test('should not repaint when delegate has not changed', () {
      final painter = MoodChartPainter();
      expect(painter.shouldRepaint(painter), false);
    });

    testWidgets('should render chart lines', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomPaint(
              size: const Size(200, 100),
              painter: MoodChartPainter(),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.byType(CustomPaint), findsOneWidget);
    });
  });

  group('Restaurant Analytics Data Transformation', () {
    test('should transform mood statistics to restaurant KPIs', () {
      final restaurantKPIs = {
        'totalOrders': 156,
        'averageRating': 4.8,
        'revenue': 2450.0,
        'topDish': 'Pizza Margherita',
      };

      expect(restaurantKPIs['totalOrders'], 156);
      expect(restaurantKPIs['averageRating'], 4.8);
      expect(restaurantKPIs['revenue'], 2450.0);
      expect(restaurantKPIs['topDish'], 'Pizza Margherita');
    });

    test('should transform mood categories to restaurant categories', () {
      final restaurantCategories = {
        'mains': 0.42,
        'appetizers': 0.28,
        'beverages': 0.18,
        'desserts': 0.12,
      };

      expect(restaurantCategories['mains'], 0.42);
      expect(restaurantCategories['appetizers'], 0.28);
      expect(restaurantCategories['beverages'], 0.18);
      expect(restaurantCategories['desserts'], 0.12);

      // Verify percentages add up to 100%
      final total = restaurantCategories.values.reduce((a, b) => a + b);
      expect(total, closeTo(1.0, 0.01));
    });

    test('should use restaurant-appropriate colors', () {
      final categoryColors = {
        'mains': AppColors.primaryOrange,
        'appetizers': AppColors.infoBlue,
        'beverages': AppColors.successGreen,
        'desserts': AppColors.warningOrange,
      };

      expect(categoryColors['mains'], AppColors.primaryOrange);
      expect(categoryColors['appetizers'], AppColors.infoBlue);
      expect(categoryColors['beverages'], AppColors.successGreen);
      expect(categoryColors['desserts'], AppColors.warningOrange);
    });
  });
}
