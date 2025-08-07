/// Restaurant-specific constants for Kebar Restaurant
class RestaurantConstants {
  RestaurantConstants._();

  // Restaurant Information
  static const String restaurantName = 'Kebar Restaurant';
  static const String restaurantSlogan = 'Where every meal tells a story';
  static const String restaurantDescription =
      'Experience authentic flavors and exceptional service at Kebar Restaurant';

  // Contact Information
  static const String restaurantPhone = '+1 (555) 123-4567';
  static const String restaurantEmail = 'info@kebarrestaurant.com';
  static const String restaurantAddress =
      '123 Culinary Street, Food District, City 12345';
  static const String restaurantWebsite = 'www.kebarrestaurant.com';

  // Operating Hours
  static const Map<String, String> operatingHours = {
    'Monday': '11:00 AM - 10:00 PM',
    'Tuesday': '11:00 AM - 10:00 PM',
    'Wednesday': '11:00 AM - 10:00 PM',
    'Thursday': '11:00 AM - 10:00 PM',
    'Friday': '11:00 AM - 11:00 PM',
    'Saturday': '10:00 AM - 11:00 PM',
    'Sunday': '10:00 AM - 9:00 PM',
  };

  // Menu Categories
  static const List<String> menuCategories = [
    'Appetizers',
    'Main Courses',
    'Desserts',
    'Beverages',
    'Specials',
  ];

  // Restaurant Features
  static const List<String> restaurantFeatures = [
    'Free WiFi',
    'Outdoor Seating',
    'Takeout Available',
    'Delivery Service',
    'Private Events',
    'Catering Services',
  ];

  // Social Media
  static const Map<String, String> socialMedia = {
    'facebook': '@KebarRestaurant',
    'instagram': '@kebar_restaurant',
    'twitter': '@KebarEats',
  };

  // App Navigation Labels
  static const Map<String, String> navigationLabels = {
    'home': 'Home',
    'menu': 'Menu',
    'orders': 'Orders',
    'profile': 'Profile',
  };

  // Quick Action Labels
  static const Map<String, String> quickActionLabels = {
    'browse_categories': 'Browse Menu',
    'reorder_favorites': 'Reorder Favorites',
    'view_cart': 'View Cart',
    'make_reservation': 'Make Reservation',
    'view_specials': 'Today\'s Specials',
    'contact_us': 'Contact Us',
  };

  // Analytics Labels
  static const Map<String, String> analyticsLabels = {
    'total_orders': 'Total Orders',
    'revenue': 'Revenue',
    'average_rating': 'Average Rating',
    'top_dish': 'Top Dish',
    'monthly_orders': 'Monthly Orders',
    'booking_streak': 'Booking Streak',
    'table_utilization': 'Table Utilization',
  };

  // Default Values
  static const int defaultTableCapacity = 4;
  static const double defaultDeliveryFee = 2.99;
  static const int defaultDeliveryTime = 30; // minutes
  static const double minimumOrderAmount = 15.00;

  // Rating System
  static const int maxRating = 5;
  static const int minRating = 1;
  static const List<String> ratingLabels = [
    'Poor',
    'Fair',
    'Good',
    'Very Good',
    'Excellent',
  ];
}
