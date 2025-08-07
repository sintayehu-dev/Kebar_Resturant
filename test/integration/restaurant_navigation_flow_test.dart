import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';

void main() {
  group('Restaurant Navigation Flow Tests', () {
    testWidgets('should create restaurant navigation with proper theming',
        (tester) async {
      // Create a simple navigation test widget
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const RestaurantNavigationTestWidget(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify restaurant navigation structure
      expect(find.byType(BottomNavigationBar), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Menu'), findsOneWidget);
      expect(find.text('Orders'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('should navigate between restaurant sections', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const RestaurantNavigationTestWidget(),
        ),
      );

      await tester.pumpAndSettle();

      // Test navigation to Menu
      await tester.tap(find.text('Menu'));
      await tester.pumpAndSettle();

      expect(find.text('Menu Screen'), findsOneWidget);

      // Test navigation to Orders
      await tester.tap(find.text('Orders'));
      await tester.pumpAndSettle();

      expect(find.text('Orders Screen'), findsOneWidget);

      // Test navigation to Profile
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.text('Profile Screen'), findsOneWidget);

      // Test navigation back to Home
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      expect(find.text('Home Screen'), findsOneWidget);
    });

    testWidgets('should apply restaurant branding to navigation',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const RestaurantNavigationTestWidget(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify restaurant colors are applied
      final bottomNav = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );

      expect(bottomNav.selectedItemColor, AppColors.primaryOrange);
      expect(bottomNav.unselectedItemColor, AppColors.mediumGray);
    });

    testWidgets('should maintain navigation state consistency', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const RestaurantNavigationTestWidget(),
        ),
      );

      await tester.pumpAndSettle();

      // Navigate to different sections and verify state
      await tester.tap(find.text('Menu'));
      await tester.pumpAndSettle();

      final bottomNav1 = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(bottomNav1.currentIndex, 1);

      await tester.tap(find.text('Orders'));
      await tester.pumpAndSettle();

      final bottomNav2 = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(bottomNav2.currentIndex, 2);
    });

    testWidgets('should handle rapid navigation without errors',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const RestaurantNavigationTestWidget(),
        ),
      );

      await tester.pumpAndSettle();

      // Perform rapid navigation
      for (int i = 0; i < 5; i++) {
        await tester.tap(find.text('Menu'));
        await tester.pump(const Duration(milliseconds: 50));

        await tester.tap(find.text('Orders'));
        await tester.pump(const Duration(milliseconds: 50));

        await tester.tap(find.text('Home'));
        await tester.pump(const Duration(milliseconds: 50));
      }

      await tester.pumpAndSettle();

      // Verify no exceptions occurred
      expect(tester.takeException(), isNull);

      // Verify final state
      final bottomNav = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(bottomNav.currentIndex, 0);
    });
  });
}

/// Test widget that simulates restaurant navigation structure
class RestaurantNavigationTestWidget extends StatefulWidget {
  const RestaurantNavigationTestWidget({super.key});

  @override
  State<RestaurantNavigationTestWidget> createState() =>
      _RestaurantNavigationTestWidgetState();
}

class _RestaurantNavigationTestWidgetState
    extends State<RestaurantNavigationTestWidget> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const Center(child: Text('Home Screen')),
    const Center(child: Text('Menu Screen')),
    const Center(child: Text('Orders Screen')),
    const Center(child: Text('Profile Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: AppColors.primaryOrange,
        unselectedItemColor: AppColors.mediumGray,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
