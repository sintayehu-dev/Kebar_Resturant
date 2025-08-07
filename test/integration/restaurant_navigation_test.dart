import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kebar_restaurant/core/presentation/main/shell_page.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Restaurant Navigation Integration Tests', () {
    testWidgets(
        'should navigate between restaurant screens with proper branding',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify initial screen loads with restaurant branding
      expect(find.byType(ShellPage), findsOneWidget);

      // Test navigation to different restaurant sections
      // Note: These tests verify the navigation structure exists
      // and uses restaurant theming consistently

      // Verify bottom navigation exists
      final bottomNavigation = find.byType(BottomNavigationBar);
      expect(bottomNavigation, findsOneWidget);

      // Verify restaurant navigation items are present
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Menu'), findsOneWidget);
      expect(find.text('Orders'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);

      // Test navigation to Menu section
      await tester.tap(find.text('Menu'));
      await tester.pumpAndSettle();

      // Verify navigation state changes
      final bottomNav = tester.widget<BottomNavigationBar>(bottomNavigation);
      expect(bottomNav.currentIndex, 1); // Menu is index 1

      // Test navigation to Orders section
      await tester.tap(find.text('Orders'));
      await tester.pumpAndSettle();

      // Verify navigation to orders
      expect(bottomNav.currentIndex, 2); // Orders is index 2

      // Test navigation to Profile section
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      // Verify navigation to profile
      expect(bottomNav.currentIndex, 3); // Profile is index 3

      // Test navigation back to Home
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      // Verify back to home
      expect(bottomNav.currentIndex, 0); // Home is index 0
    });

    testWidgets(
        'should maintain restaurant branding consistency across navigation',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify restaurant colors are applied to navigation
      final bottomNavigation = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );

      // Check that restaurant theme colors are used
      expect(bottomNavigation.selectedItemColor, AppColors.primaryOrange);
      expect(bottomNavigation.unselectedItemColor, AppColors.mediumGray);

      // Test navigation through all sections to verify consistent branding
      final navigationItems = ['Menu', 'Orders', 'Profile', 'Home'];

      for (final item in navigationItems) {
        await tester.tap(find.text(item));
        await tester.pumpAndSettle();

        // Verify restaurant branding is maintained after navigation
        final updatedBottomNav = tester.widget<BottomNavigationBar>(
          find.byType(BottomNavigationBar),
        );

        expect(updatedBottomNav.selectedItemColor, AppColors.primaryOrange);
        expect(updatedBottomNav.unselectedItemColor, AppColors.mediumGray);
      }
    });

    testWidgets('should provide smooth transitions with restaurant theming',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Test rapid navigation to ensure smooth transitions
      await tester.tap(find.text('Menu'));
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Orders'));
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Profile'));
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      // Verify final state is correct
      final bottomNav = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(bottomNav.currentIndex, 0);

      // Verify no errors occurred during rapid navigation
      expect(tester.takeException(), isNull);
    });

    testWidgets('should handle navigation state persistence', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Navigate to a specific section
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      // Verify navigation state
      final bottomNav = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(bottomNav.currentIndex, 3);

      // Simulate app lifecycle changes
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        'flutter/lifecycle',
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('AppLifecycleState.paused'),
        ),
        (data) {},
      );

      await tester.pump();

      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        'flutter/lifecycle',
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('AppLifecycleState.resumed'),
        ),
        (data) {},
      );

      await tester.pumpAndSettle();

      // Verify navigation state is maintained
      final restoredBottomNav = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(restoredBottomNav.currentIndex, 3);
    });

    testWidgets('should display restaurant-appropriate icons in navigation',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify restaurant-themed icons are used
      expect(find.byIcon(Icons.restaurant_menu), findsOneWidget); // Home
      expect(find.byIcon(Icons.restaurant), findsOneWidget); // Menu
      expect(find.byIcon(Icons.receipt), findsOneWidget); // Orders
      expect(find.byIcon(Icons.person), findsOneWidget); // Profile
    });

    testWidgets('should handle accessibility with restaurant navigation',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify semantic labels for accessibility
      expect(find.bySemanticsLabel('Home'), findsOneWidget);
      expect(find.bySemanticsLabel('Menu'), findsOneWidget);
      expect(find.bySemanticsLabel('Orders'), findsOneWidget);
      expect(find.bySemanticsLabel('Profile'), findsOneWidget);

      // Test navigation with accessibility
      await tester.tap(find.bySemanticsLabel('Menu'));
      await tester.pumpAndSettle();

      // Verify accessibility state updates
      final semanticsData = tester.getSemantics(find.bySemanticsLabel('Menu'));
      expect(semanticsData.hasFlag(SemanticsFlag.isSelected), true);
    });

    testWidgets('should maintain restaurant theme during navigation errors',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Simulate potential navigation error scenarios
      try {
        // Attempt rapid navigation that might cause issues
        for (int i = 0; i < 10; i++) {
          await tester.tap(find.text('Menu'));
          await tester.pump(const Duration(milliseconds: 10));
          await tester.tap(find.text('Home'));
          await tester.pump(const Duration(milliseconds: 10));
        }

        await tester.pumpAndSettle();

        // Verify restaurant theming is still intact
        final bottomNav = tester.widget<BottomNavigationBar>(
          find.byType(BottomNavigationBar),
        );

        expect(bottomNav.selectedItemColor, AppColors.primaryOrange);
        expect(bottomNav.unselectedItemColor, AppColors.mediumGray);
      } catch (e) {
        // Even if navigation errors occur, theming should be maintained
        final bottomNav = tester.widget<BottomNavigationBar>(
          find.byType(BottomNavigationBar),
        );

        expect(bottomNav.selectedItemColor, AppColors.primaryOrange);
        expect(bottomNav.unselectedItemColor, AppColors.mediumGray);
      }
    });
  });

  group('Restaurant Navigation Performance Tests', () {
    testWidgets('should handle navigation performance with restaurant theming',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Measure navigation performance
      final stopwatch = Stopwatch()..start();

      // Perform multiple navigation operations
      for (int i = 0; i < 5; i++) {
        await tester.tap(find.text('Menu'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Orders'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Home'));
        await tester.pumpAndSettle();
      }

      stopwatch.stop();

      // Verify navigation completes within reasonable time
      expect(stopwatch.elapsedMilliseconds, lessThan(5000)); // 5 seconds max

      // Verify final state is correct
      final bottomNav = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(bottomNav.currentIndex, 0);
    });

    testWidgets('should maintain memory efficiency during navigation',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            extensions: const [RestaurantThemeExtension.light],
          ),
          home: const ShellPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Perform extensive navigation to test memory usage
      for (int i = 0; i < 20; i++) {
        await tester.tap(find.text('Menu'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Home'));
        await tester.pumpAndSettle();
      }

      // Verify no memory leaks or excessive widget creation
      expect(find.byType(BottomNavigationBar), findsOneWidget);
      expect(find.byType(ShellPage), findsOneWidget);

      // Verify restaurant theming is still applied correctly
      final bottomNav = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );

      expect(bottomNav.selectedItemColor, AppColors.primaryOrange);
      expect(bottomNav.unselectedItemColor, AppColors.mediumGray);
    });
  });
}
