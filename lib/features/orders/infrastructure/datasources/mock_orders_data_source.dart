import '../../../cart/domain/entities/cart_item.dart';
import '../../../menu/domain/entities/food_item.dart';
import '../../domain/entities/order.dart';

/// Mock data source for orders
class MockOrdersDataSource {
  static List<Order> getMockOrders() {
    final mockFoodItems = _getMockFoodItems();
    final mockCartItems = _getMockCartItems(mockFoodItems);

    return [
      Order(
        id: '1',
        orderNumber: 'ORD001',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
        status: OrderStatus.preparing,
        items: [mockCartItems[0], mockCartItems[1]],
        totalAmount: 28.50,
        tableNumber: 5,
        specialInstructions: 'Extra spicy, no onions',
        estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 15)),
        paymentMethod: 'Credit Card',
      ),
      Order(
        id: '2',
        orderNumber: 'ORD002',
        orderDate: DateTime.now().subtract(const Duration(days: 1)),
        status: OrderStatus.delivered,
        items: [mockCartItems[2]],
        totalAmount: 15.99,
        tableNumber: 3,
        actualDeliveryTime:
            DateTime.now().subtract(const Duration(days: 1, hours: 1)),
        paymentMethod: 'Cash',
      ),
      Order(
        id: '3',
        orderNumber: 'ORD003',
        orderDate: DateTime.now().subtract(const Duration(minutes: 30)),
        status: OrderStatus.confirmed,
        items: [mockCartItems[0], mockCartItems[3]],
        totalAmount: 32.75,
        tableNumber: 8,
        specialInstructions: 'Medium spice level',
        estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 25)),
        paymentMethod: 'Credit Card',
      ),
      Order(
        id: '4',
        orderNumber: 'ORD004',
        orderDate: DateTime.now().subtract(const Duration(days: 2)),
        status: OrderStatus.cancelled,
        items: [mockCartItems[1], mockCartItems[2]],
        totalAmount: 24.48,
        tableNumber: 12,
        paymentMethod: 'Debit Card',
      ),
      Order(
        id: '5',
        orderNumber: 'ORD005',
        orderDate: DateTime.now().subtract(const Duration(minutes: 10)),
        status: OrderStatus.pending,
        items: [mockCartItems[4]],
        totalAmount: 8.99,
        tableNumber: 2,
        estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 35)),
        paymentMethod: 'Credit Card',
      ),
      Order(
        id: '6',
        orderNumber: 'ORD006',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
        status: OrderStatus.ready,
        items: [mockCartItems[0], mockCartItems[2], mockCartItems[4]],
        totalAmount: 41.47,
        tableNumber: 7,
        specialInstructions: 'Please pack separately',
        estimatedDeliveryTime:
            DateTime.now().subtract(const Duration(minutes: 5)),
        paymentMethod: 'Credit Card',
      ),
    ];
  }

  static List<FoodItem> _getMockFoodItems() {
    return [
      const FoodItem(
        id: '1',
        name: 'Spicy Chicken Tikka',
        price: 16.99,
        category: 'Mains',
        description:
            'Tender chicken marinated in spices and grilled to perfection',
        imageUrl: 'assets/images/chicken_tikka.jpg',
        isSpecial: true,
        rating: 4.5,
        allergens: ['Dairy'],
        preparationTime: 20,
      ),
      const FoodItem(
        id: '2',
        name: 'Vegetable Samosa',
        price: 7.99,
        category: 'Appetizers',
        description: 'Crispy pastry filled with spiced vegetables',
        imageUrl: 'assets/images/samosa.jpg',
        rating: 4.2,
        allergens: ['Gluten'],
        preparationTime: 10,
      ),
      const FoodItem(
        id: '3',
        name: 'Mango Lassi',
        price: 5.99,
        category: 'Beverages',
        description: 'Refreshing yogurt drink with mango',
        imageUrl: 'assets/images/mango_lassi.jpg',
        rating: 4.7,
        allergens: ['Dairy'],
        preparationTime: 5,
      ),
      const FoodItem(
        id: '4',
        name: 'Lamb Biryani',
        price: 22.99,
        category: 'Mains',
        description: 'Aromatic basmati rice with tender lamb and spices',
        imageUrl: 'assets/images/lamb_biryani.jpg',
        isSpecial: true,
        rating: 4.8,
        allergens: ['Dairy'],
        preparationTime: 30,
      ),
      const FoodItem(
        id: '5',
        name: 'Gulab Jamun',
        price: 6.99,
        category: 'Desserts',
        description: 'Sweet milk dumplings in sugar syrup',
        imageUrl: 'assets/images/gulab_jamun.jpg',
        rating: 4.4,
        allergens: ['Dairy', 'Gluten'],
        preparationTime: 5,
      ),
    ];
  }

  static List<CartItem> _getMockCartItems(List<FoodItem> foodItems) {
    return [
      CartItem(
        id: '1',
        foodItem: foodItems[0],
        quantity: 1,
        customizations: ['Extra Spicy'],
        specialInstructions: 'No onions',
      ),
      CartItem(
        id: '2',
        foodItem: foodItems[1],
        quantity: 2,
        customizations: ['Extra Crispy'],
      ),
      CartItem(
        id: '3',
        foodItem: foodItems[2],
        quantity: 1,
      ),
      CartItem(
        id: '4',
        foodItem: foodItems[3],
        quantity: 1,
        customizations: ['Medium Spice'],
      ),
      CartItem(
        id: '5',
        foodItem: foodItems[4],
        quantity: 1,
        customizations: ['Extra Sweet'],
      ),
    ];
  }
}
