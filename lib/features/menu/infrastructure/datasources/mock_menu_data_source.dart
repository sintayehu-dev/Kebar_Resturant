import '../../domain/entities/food_item.dart';

/// Mock data source for menu items
class MockMenuDataSource {
  static const List<String> categories = [
    'All',
    'Appetizers',
    'Mains',
    'Desserts',
    'Beverages',
    'Salads',
    'Soups',
  ];

  static final List<FoodItem> _mockFoodItems = [
    // Appetizers
    const FoodItem(
      id: '1',
      name: 'Crispy Calamari',
      price: 12.99,
      category: 'Appetizers',
      description: 'Fresh squid rings served with marinara sauce and lemon',
      isSpecial: true,
      rating: 4.5,
      allergens: ['seafood'],
      preparationTime: 15,
    ),
    const FoodItem(
      id: '2',
      name: 'Buffalo Wings',
      price: 10.99,
      category: 'Appetizers',
      description: 'Spicy chicken wings with blue cheese dip',
      rating: 4.2,
      allergens: ['dairy'],
      preparationTime: 20,
    ),
    const FoodItem(
      id: '3',
      name: 'Bruschetta Trio',
      price: 9.99,
      category: 'Appetizers',
      description: 'Three varieties of toasted bread with fresh toppings',
      rating: 4.0,
      allergens: ['gluten'],
      preparationTime: 10,
    ),

    // Mains
    const FoodItem(
      id: '4',
      name: 'Grilled Salmon',
      price: 24.99,
      category: 'Mains',
      description: 'Atlantic salmon with herb butter and seasonal vegetables',
      isSpecial: true,
      rating: 4.7,
      allergens: ['fish'],
      preparationTime: 25,
    ),
    const FoodItem(
      id: '5',
      name: 'Ribeye Steak',
      price: 32.99,
      category: 'Mains',
      description: '12oz prime ribeye with garlic mashed potatoes',
      rating: 4.8,
      preparationTime: 30,
    ),
    const FoodItem(
      id: '6',
      name: 'Chicken Parmesan',
      price: 19.99,
      category: 'Mains',
      description: 'Breaded chicken breast with marinara and mozzarella',
      rating: 4.3,
      allergens: ['gluten', 'dairy'],
      preparationTime: 25,
    ),
    const FoodItem(
      id: '7',
      name: 'Vegetarian Pasta',
      price: 16.99,
      category: 'Mains',
      description: 'Penne with roasted vegetables and pesto sauce',
      rating: 4.1,
      allergens: ['gluten', 'nuts'],
      preparationTime: 20,
    ),

    // Desserts
    const FoodItem(
      id: '8',
      name: 'Chocolate Lava Cake',
      price: 8.99,
      category: 'Desserts',
      description:
          'Warm chocolate cake with molten center and vanilla ice cream',
      isSpecial: true,
      rating: 4.6,
      allergens: ['dairy', 'eggs', 'gluten'],
      preparationTime: 15,
    ),
    const FoodItem(
      id: '9',
      name: 'Tiramisu',
      price: 7.99,
      category: 'Desserts',
      description: 'Classic Italian dessert with coffee and mascarpone',
      rating: 4.4,
      allergens: ['dairy', 'eggs', 'gluten'],
      preparationTime: 5,
    ),
    const FoodItem(
      id: '10',
      name: 'Fresh Berry Tart',
      price: 6.99,
      category: 'Desserts',
      description: 'Seasonal berries on vanilla custard with pastry shell',
      rating: 4.2,
      allergens: ['dairy', 'eggs', 'gluten'],
      preparationTime: 5,
    ),

    // Beverages
    const FoodItem(
      id: '11',
      name: 'Craft Beer Selection',
      price: 5.99,
      category: 'Beverages',
      description: 'Local craft beer on tap - ask your server',
      rating: 4.0,
      allergens: ['gluten'],
    ),
    const FoodItem(
      id: '12',
      name: 'House Wine',
      price: 7.99,
      category: 'Beverages',
      description: 'Red or white wine by the glass',
      rating: 3.8,
    ),
    const FoodItem(
      id: '13',
      name: 'Fresh Juice',
      price: 4.99,
      category: 'Beverages',
      description: 'Orange, apple, or cranberry juice',
      rating: 4.1,
    ),

    // Salads
    const FoodItem(
      id: '14',
      name: 'Caesar Salad',
      price: 11.99,
      category: 'Salads',
      description:
          'Romaine lettuce with parmesan, croutons, and caesar dressing',
      rating: 4.2,
      allergens: ['dairy', 'gluten'],
      preparationTime: 10,
    ),
    const FoodItem(
      id: '15',
      name: 'Mediterranean Bowl',
      price: 13.99,
      category: 'Salads',
      description: 'Mixed greens with olives, feta, and balsamic vinaigrette',
      rating: 4.3,
      allergens: ['dairy'],
      preparationTime: 12,
    ),

    // Soups
    const FoodItem(
      id: '16',
      name: 'Tomato Basil Soup',
      price: 6.99,
      category: 'Soups',
      description: 'Creamy tomato soup with fresh basil',
      rating: 4.0,
      allergens: ['dairy'],
      preparationTime: 8,
    ),
    const FoodItem(
      id: '17',
      name: 'Chicken Noodle Soup',
      price: 7.99,
      category: 'Soups',
      description: 'Classic chicken soup with vegetables and egg noodles',
      rating: 4.1,
      allergens: ['gluten', 'eggs'],
      preparationTime: 10,
    ),
  ];

  /// Get all food items
  static List<FoodItem> getAllFoodItems() {
    return List.from(_mockFoodItems);
  }

  /// Get food items by category
  static List<FoodItem> getFoodItemsByCategory(String category) {
    if (category.toLowerCase() == 'all') {
      return getAllFoodItems();
    }
    return _mockFoodItems
        .where((item) => item.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  /// Search food items by name or description
  static List<FoodItem> searchFoodItems(String query) {
    if (query.isEmpty) {
      return getAllFoodItems();
    }

    final lowerQuery = query.toLowerCase();
    return _mockFoodItems.where((item) {
      return item.name.toLowerCase().contains(lowerQuery) ||
          (item.description?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }

  /// Filter food items by category and search query
  static List<FoodItem> filterFoodItems({
    String? category,
    String? searchQuery,
  }) {
    List<FoodItem> items = getAllFoodItems();

    // Filter by category
    if (category != null && category.toLowerCase() != 'all') {
      items = items
          .where(
              (item) => item.category.toLowerCase() == category.toLowerCase())
          .toList();
    }

    // Filter by search query
    if (searchQuery != null && searchQuery.isNotEmpty) {
      final lowerQuery = searchQuery.toLowerCase();
      items = items.where((item) {
        return item.name.toLowerCase().contains(lowerQuery) ||
            (item.description?.toLowerCase().contains(lowerQuery) ?? false);
      }).toList();
    }

    return items;
  }

  /// Get special offers
  static List<FoodItem> getSpecialOffers() {
    return _mockFoodItems.where((item) => item.isSpecial).toList();
  }

  /// Get food item by ID
  static FoodItem? getFoodItemById(String id) {
    try {
      return _mockFoodItems.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
}
