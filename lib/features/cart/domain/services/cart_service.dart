import 'package:flutter/material.dart';
import '../../../menu/domain/entities/food.dart';
import '../../../menu/domain/entities/food_item.dart';
import '../entities/cart_item.dart';
import '../../infrastructure/datasources/mock_cart_data_source.dart';

/// Service for managing cart operations
class CartService {
  static final List<VoidCallback> _listeners = [];

  /// Add a food item to cart with quantity and customizations
  static void addToCart({
    required Food food,
    int quantity = 1,
    List<String> customizations = const [],
    String? specialInstructions,
  }) {
    // Map Food (API entity) to FoodItem (cart entity)
    final foodItem = _mapFoodToFoodItem(food);
    
    // Create cart item
    final cartItem = CartItem(
      id: UniqueKey().toString(),
      foodItem: foodItem,
      quantity: quantity,
      customizations: customizations,
      specialInstructions: specialInstructions,
    );
    
    // Add to cart
    MockCartDataSource.addToCart(cartItem);
    
    // Notify listeners
    _notifyListeners();
  }
  
  /// Add a listener for cart changes
  static void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }
  
  /// Remove a listener
  static void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }
  
  /// Notify all listeners
  static void _notifyListeners() {
    for (final listener in _listeners) {
      listener();
    }
  }
  
  /// Map Food (API entity) to FoodItem (cart entity)
  static FoodItem _mapFoodToFoodItem(Food food) {
    return FoodItem(
      id: food.foodId ?? food.id.toString(),
      name: food.name ?? 'Unknown Item',
      price: food.price,
      category: 'Food', // Default category since Food doesn't have category
      description: 'Delicious ${food.name ?? 'dish'} prepared with fresh ingredients',
      imageUrl: food.foodImage,
      isSpecial: false, // Default since Food doesn't have isSpecial
      rating: 4.5, // Default rating
      allergens: const [], // Empty since Food doesn't have allergens
      isAvailable: true, // Default to available
      preparationTime: 15, // Default preparation time
    );
  }
  
  /// Show success snackbar
  static void showAddToCartSuccess(BuildContext context, String itemName, int quantity) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$itemName (x$quantity) added to cart'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'View Cart',
          textColor: Colors.white,
          onPressed: () {
            // Navigate to cart page
            // context.go('/cart'); // Uncomment when router is available
          },
        ),
      ),
    );
  }
  
  /// Get cart item count
  static int getCartItemCount() {
    return MockCartDataSource.getItemCount();
  }
  
  /// Get cart subtotal
  static double getCartSubtotal() {
    return MockCartDataSource.getSubtotal();
  }
  
  /// Clear cart and notify listeners
  static void clearCart() {
    MockCartDataSource.clearCart();
    _notifyListeners();
  }
}
