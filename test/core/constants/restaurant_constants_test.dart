import 'package:flutter_test/flutter_test.dart';
import 'package:kebar_restaurant/core/constants/restaurant_constants.dart';

void main() {
  group('RestaurantConstants', () {
    test('should have correct restaurant information', () {
      expect(RestaurantConstants.restaurantName, 'Kebar Restaurant');
      expect(RestaurantConstants.restaurantSlogan,
          'Where every meal tells a story');
      expect(RestaurantConstants.restaurantDescription,
          'Experience authentic flavors and exceptional service at Kebar Restaurant');
    });

    test('should have correct contact information', () {
      expect(RestaurantConstants.restaurantPhone, '+1 (555) 123-4567');
      expect(RestaurantConstants.restaurantEmail, 'info@kebarrestaurant.com');
      expect(RestaurantConstants.restaurantAddress,
          '123 Culinary Street, Food District, City 12345');
      expect(RestaurantConstants.restaurantWebsite, 'www.kebarrestaurant.com');
    });

    test('should have complete operating hours for all days', () {
      final operatingHours = RestaurantConstants.operatingHours;

      expect(operatingHours.length, 7);
      expect(operatingHours['Monday'], '11:00 AM - 10:00 PM');
      expect(operatingHours['Tuesday'], '11:00 AM - 10:00 PM');
      expect(operatingHours['Wednesday'], '11:00 AM - 10:00 PM');
      expect(operatingHours['Thursday'], '11:00 AM - 10:00 PM');
      expect(operatingHours['Friday'], '11:00 AM - 11:00 PM');
      expect(operatingHours['Saturday'], '10:00 AM - 11:00 PM');
      expect(operatingHours['Sunday'], '10:00 AM - 9:00 PM');
    });

    test('should have correct menu categories', () {
      final categories = RestaurantConstants.menuCategories;

      expect(categories.length, 5);
      expect(categories, contains('Appetizers'));
      expect(categories, contains('Main Courses'));
      expect(categories, contains('Desserts'));
      expect(categories, contains('Beverages'));
      expect(categories, contains('Specials'));
    });

    test('should have restaurant features list', () {
      final features = RestaurantConstants.restaurantFeatures;

      expect(features.length, 6);
      expect(features, contains('Free WiFi'));
      expect(features, contains('Outdoor Seating'));
      expect(features, contains('Takeout Available'));
      expect(features, contains('Delivery Service'));
      expect(features, contains('Private Events'));
      expect(features, contains('Catering Services'));
    });

    test('should have social media handles', () {
      final socialMedia = RestaurantConstants.socialMedia;

      expect(socialMedia.length, 3);
      expect(socialMedia['facebook'], '@KebarRestaurant');
      expect(socialMedia['instagram'], '@kebar_restaurant');
      expect(socialMedia['twitter'], '@KebarEats');
    });

    test('should have navigation labels for restaurant app', () {
      final navigationLabels = RestaurantConstants.navigationLabels;

      expect(navigationLabels.length, 4);
      expect(navigationLabels['home'], 'Home');
      expect(navigationLabels['menu'], 'Menu');
      expect(navigationLabels['orders'], 'Orders');
      expect(navigationLabels['profile'], 'Profile');
    });

    test('should have quick action labels', () {
      final quickActionLabels = RestaurantConstants.quickActionLabels;

      expect(quickActionLabels.length, 6);
      expect(quickActionLabels['browse_categories'], 'Browse Menu');
      expect(quickActionLabels['reorder_favorites'], 'Reorder Favorites');
      expect(quickActionLabels['view_cart'], 'View Cart');
      expect(quickActionLabels['make_reservation'], 'Make Reservation');
      expect(quickActionLabels['view_specials'], 'Today\'s Specials');
      expect(quickActionLabels['contact_us'], 'Contact Us');
    });

    test('should have analytics labels for restaurant metrics', () {
      final analyticsLabels = RestaurantConstants.analyticsLabels;

      expect(analyticsLabels.length, 7);
      expect(analyticsLabels['total_orders'], 'Total Orders');
      expect(analyticsLabels['revenue'], 'Revenue');
      expect(analyticsLabels['average_rating'], 'Average Rating');
      expect(analyticsLabels['top_dish'], 'Top Dish');
      expect(analyticsLabels['monthly_orders'], 'Monthly Orders');
      expect(analyticsLabels['booking_streak'], 'Booking Streak');
      expect(analyticsLabels['table_utilization'], 'Table Utilization');
    });

    test('should have correct default values', () {
      expect(RestaurantConstants.defaultTableCapacity, 4);
      expect(RestaurantConstants.defaultDeliveryFee, 2.99);
      expect(RestaurantConstants.defaultDeliveryTime, 30);
      expect(RestaurantConstants.minimumOrderAmount, 15.00);
    });

    test('should have rating system configuration', () {
      expect(RestaurantConstants.maxRating, 5);
      expect(RestaurantConstants.minRating, 1);

      final ratingLabels = RestaurantConstants.ratingLabels;
      expect(ratingLabels.length, 5);
      expect(ratingLabels[0], 'Poor');
      expect(ratingLabels[1], 'Fair');
      expect(ratingLabels[2], 'Good');
      expect(ratingLabels[3], 'Very Good');
      expect(ratingLabels[4], 'Excellent');
    });

    test('should have valid phone number format', () {
      final phoneRegex = RegExp(r'^\+1 \(\d{3}\) \d{3}-\d{4}$');
      expect(phoneRegex.hasMatch(RestaurantConstants.restaurantPhone), true);
    });

    test('should have valid email format', () {
      final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
      expect(emailRegex.hasMatch(RestaurantConstants.restaurantEmail), true);
    });

    test('should have valid website format', () {
      final websiteRegex = RegExp(r'^www\.[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
      expect(
          websiteRegex.hasMatch(RestaurantConstants.restaurantWebsite), true);
    });

    test('should have consistent time format in operating hours', () {
      final timeRegex =
          RegExp(r'^\d{1,2}:\d{2} (AM|PM) - \d{1,2}:\d{2} (AM|PM)$');

      RestaurantConstants.operatingHours.values.forEach((hours) {
        expect(timeRegex.hasMatch(hours), true,
            reason: 'Invalid time format: $hours');
      });
    });

    test('should have reasonable default values', () {
      expect(RestaurantConstants.defaultTableCapacity, greaterThan(0));
      expect(RestaurantConstants.defaultDeliveryFee, greaterThan(0));
      expect(RestaurantConstants.defaultDeliveryTime, greaterThan(0));
      expect(RestaurantConstants.minimumOrderAmount, greaterThan(0));
    });

    test('should have valid social media handle format', () {
      RestaurantConstants.socialMedia.values.forEach((handle) {
        expect(handle.startsWith('@'), true,
            reason: 'Social media handle should start with @: $handle');
        expect(handle.length, greaterThan(1),
            reason: 'Social media handle should have content after @: $handle');
      });
    });
  });
}
