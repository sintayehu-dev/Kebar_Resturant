import '../../../menu/domain/entities/food_item.dart';
import '../../domain/entities/cart_item.dart';

/// Mock data source for cart functionality
class MockCartDataSource {
  static List<CartItem> _cartItems = [];

  /// Get all cart items
  static List<CartItem> getCartItems() {
    return List.from(_cartItems);
  }

  /// Add item to cart
  static void addToCart(CartItem item) {
    final existingIndex = _cartItems.indexWhere(
      (cartItem) =>
          cartItem.foodItem.id == item.foodItem.id &&
          _areCustomizationsEqual(cartItem.customizations, item.customizations),
    );

    if (existingIndex != -1) {
      // Update quantity if item already exists
      _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
        quantity: _cartItems[existingIndex].quantity + item.quantity,
      );
    } else {
      // Add new item
      _cartItems.add(item);
    }
  }

  /// Update cart item quantity
  static void updateQuantity(String itemId, int quantity) {
    final index = _cartItems.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      if (quantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
      }
    }
  }

  /// Remove item from cart
  static void removeFromCart(String itemId) {
    _cartItems.removeWhere((item) => item.id == itemId);
  }

  /// Clear all cart items
  static void clearCart() {
    _cartItems.clear();
  }

  /// Get cart subtotal
  static double getSubtotal() {
    return _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  /// Get cart item count
  static int getItemCount() {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  /// Check if customizations are equal
  static bool _areCustomizationsEqual(List<String> list1, List<String> list2) {
    if (list1.length != list2.length) return false;
    final sorted1 = List<String>.from(list1)..sort();
    final sorted2 = List<String>.from(list2)..sort();
    for (int i = 0; i < sorted1.length; i++) {
      if (sorted1[i] != sorted2[i]) return false;
    }
    return true;
  }

  /// Initialize with sample cart items for testing
  static void initializeSampleData() {
    _cartItems = [
      CartItem(
        id: 'cart_1',
        foodItem: const FoodItem(
          id: 'food_1',
          name: 'Margherita Pizza',
          price: 18.99,
          category: 'Mains',
          description:
              'Classic pizza with fresh mozzarella, tomatoes, and basil',
          imageUrl: 'https://example.com/margherita.jpg',
          isSpecial: false,
          rating: 4.5,
          allergens: ['Gluten', 'Dairy'],
        ),
        quantity: 2,
        customizations: ['Extra Cheese', 'Thin Crust'],
        specialInstructions: 'Please make it extra crispy',
      ),
      CartItem(
        id: 'cart_2',
        foodItem: const FoodItem(
          id: 'food_2',
          name: 'Caesar Salad',
          price: 12.50,
          category: 'Appetizers',
          description:
              'Fresh romaine lettuce with caesar dressing and croutons',
          imageUrl: 'https://example.com/caesar.jpg',
          isSpecial: false,
          rating: 4.2,
          allergens: ['Dairy', 'Eggs'],
        ),
        quantity: 1,
        customizations: ['No Croutons', 'Extra Dressing'],
      ),
      CartItem(
        id: 'cart_3',
        foodItem: const FoodItem(
          id: 'food_3',
          name: 'Chocolate Lava Cake',
          price: 8.99,
          category: 'Desserts',
          description: 'Warm chocolate cake with molten center',
          imageUrl: 'https://example.com/lava-cake.jpg',
          isSpecial: true,
          rating: 4.8,
          allergens: ['Gluten', 'Dairy', 'Eggs'],
        ),
        quantity: 1,
        customizations: ['Vanilla Ice Cream'],
      ),
    ];
  }

  /// Apply promo code and return discount amount
  static double applyPromoCode(String promoCode) {
    final subtotal = getSubtotal();

    switch (promoCode.toUpperCase()) {
      case 'SAVE10':
        return subtotal * 0.10; // 10% discount
      case 'SAVE20':
        return subtotal * 0.20; // 20% discount
      case 'FIRST5':
        return 5.0; // $5 off
      case 'WELCOME':
        return subtotal * 0.15; // 15% discount
      default:
        return 0.0; // Invalid promo code
    }
  }

  /// Calculate tax (8.5%)
  static double calculateTax(double subtotal) {
    return subtotal * 0.085;
  }

  /// Calculate delivery fee
  static double calculateDeliveryFee(double subtotal) {
    if (subtotal >= 30.0) return 0.0; // Free delivery over $30
    return 3.99;
  }
}
