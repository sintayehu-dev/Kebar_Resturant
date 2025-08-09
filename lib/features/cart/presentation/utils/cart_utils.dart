import '../../infrastructure/datasources/mock_cart_data_source.dart';

/// Utility class for cart-related operations
class CartUtils {
  /// Initialize cart with sample data for testing
  static void initializeSampleData() {
    MockCartDataSource.initializeSampleData();
  }

  /// Get formatted price string
  static String formatPrice(double price) {
    return '\$${price.toStringAsFixed(2)}';
  }

  /// Calculate savings percentage
  static double calculateSavingsPercentage(
      double originalPrice, double discountedPrice) {
    if (originalPrice <= 0) return 0.0;
    return ((originalPrice - discountedPrice) / originalPrice) * 100;
  }

  /// Validate promo code format
  static bool isValidPromoCodeFormat(String promoCode) {
    if (promoCode.isEmpty) return false;
    // Basic validation: alphanumeric, 3-20 characters
    final regex = RegExp(r'^[A-Z0-9]{3,20}$');
    return regex.hasMatch(promoCode.toUpperCase());
  }
}
