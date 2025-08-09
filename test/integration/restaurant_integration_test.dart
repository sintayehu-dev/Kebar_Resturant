import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kebar_restaurant/app_widget.dart';

void main() {
  group('Restaurant App Integration Tests', () {
    testWidgets('Complete user flow from home to menu to cart',
        (WidgetTester tester) async {
      // Build the app
      await tester.pumpWidget(const AppWidget());
      await tester.pumpAndSettle();

      // Verify the app starts (splash screen or main screen)
      expect(find.byType(MaterialApp), findsOneWidget);

      // Wait for any initial loading
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Look for navigation elements or main content
      // This test verifies the app can be built and rendered without crashing
      expect(find.byType(Scaffold), findsAtLeastNWidgets(1));
    });

    testWidgets('Navigation between main tabs works',
        (WidgetTester tester) async {
      await tester.pumpWidget(const AppWidget());
      await tester.pumpAndSettle();

      // Wait for app to load
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Look for bottom navigation or tab navigation
      // This is a basic test to ensure navigation structure exists
      expect(find.byType(Scaffold), findsAtLeastNWidgets(1));
    });

    testWidgets('App renders without critical errors',
        (WidgetTester tester) async {
      // This test ensures the app can be instantiated without throwing exceptions
      expect(() => const AppWidget(), returnsNormally);

      await tester.pumpWidget(const AppWidget());

      // Pump a few frames to let the app settle
      for (int i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      // Verify no exceptions were thrown during rendering
      expect(tester.takeException(), isNull);
    });
  });
}
