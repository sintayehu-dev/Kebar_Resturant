import 'package:equatable/equatable.dart';
import '../../../menu/domain/entities/food_item.dart';

/// Cart item entity representing a food item in the cart with quantity and customizations
class CartItem extends Equatable {
  const CartItem({
    required this.id,
    required this.foodItem,
    required this.quantity,
    this.customizations = const [],
    this.specialInstructions,
  });

  final String id;
  final FoodItem foodItem;
  final int quantity;
  final List<String> customizations;
  final String? specialInstructions;

  /// Calculate total price for this cart item
  double get totalPrice => foodItem.price * quantity;

  @override
  List<Object?> get props => [
        id,
        foodItem,
        quantity,
        customizations,
        specialInstructions,
      ];

  CartItem copyWith({
    String? id,
    FoodItem? foodItem,
    int? quantity,
    List<String>? customizations,
    String? specialInstructions,
  }) {
    return CartItem(
      id: id ?? this.id,
      foodItem: foodItem ?? this.foodItem,
      quantity: quantity ?? this.quantity,
      customizations: customizations ?? this.customizations,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }
}
