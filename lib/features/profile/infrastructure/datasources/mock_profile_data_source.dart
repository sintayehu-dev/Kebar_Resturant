import '../../domain/entities/user_preferences.dart';
import '../../domain/entities/favorite_item.dart';

class MockProfileDataSource {
  static const List<String> availableDietaryRestrictions = [
    'Vegetarian',
    'Vegan',
    'Gluten-Free',
    'Dairy-Free',
    'Keto',
    'Paleo',
    'Low-Carb',
    'Halal',
    'Kosher',
  ];

  static const List<String> availableAllergens = [
    'Nuts',
    'Peanuts',
    'Dairy',
    'Eggs',
    'Soy',
    'Wheat',
    'Fish',
    'Shellfish',
    'Sesame',
  ];

  static UserPreferences getMockUserPreferences() {
    return const UserPreferences(
      dietaryRestrictions: ['Vegetarian', 'Gluten-Free'],
      allergens: ['Nuts', 'Dairy'],
      spiceLevel: 3,
      notificationsEnabled: true,
    );
  }

  static List<FavoriteItem> getMockFavoriteItems() {
    return [
      const FavoriteItem(
        id: '1',
        name: 'Margherita Pizza',
        description: 'Classic pizza with fresh mozzarella and basil',
        price: 12.99,
        category: 'Pizza',
        imageUrl: null,
        rating: 4.5,
      ),
      const FavoriteItem(
        id: '2',
        name: 'Caesar Salad',
        description: 'Fresh romaine lettuce with parmesan and croutons',
        price: 8.99,
        category: 'Salads',
        imageUrl: null,
        rating: 4.2,
      ),
      const FavoriteItem(
        id: '3',
        name: 'Chocolate Brownie',
        description: 'Rich chocolate brownie with vanilla ice cream',
        price: 6.99,
        category: 'Desserts',
        imageUrl: null,
        rating: 4.8,
      ),
      const FavoriteItem(
        id: '4',
        name: 'Grilled Salmon',
        description: 'Fresh Atlantic salmon with herbs and lemon',
        price: 18.99,
        category: 'Seafood',
        imageUrl: null,
        rating: 4.6,
      ),
    ];
  }
}
