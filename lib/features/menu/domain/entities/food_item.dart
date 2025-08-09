import 'package:equatable/equatable.dart';

/// Food item entity representing a menu item
class FoodItem extends Equatable {
  const FoodItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.description,
    this.imageUrl,
    this.isSpecial = false,
    this.rating,
    this.allergens = const [],
    this.isAvailable = true,
    this.preparationTime,
  });

  final String id;
  final String name;
  final double price;
  final String category;
  final String? description;
  final String? imageUrl;
  final bool isSpecial;
  final double? rating;
  final List<String> allergens;
  final bool isAvailable;
  final int? preparationTime; // in minutes

  @override
  List<Object?> get props => [
        id,
        name,
        price,
        category,
        description,
        imageUrl,
        isSpecial,
        rating,
        allergens,
        isAvailable,
        preparationTime,
      ];

  FoodItem copyWith({
    String? id,
    String? name,
    double? price,
    String? category,
    String? description,
    String? imageUrl,
    bool? isSpecial,
    double? rating,
    List<String>? allergens,
    bool? isAvailable,
    int? preparationTime,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      category: category ?? this.category,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      isSpecial: isSpecial ?? this.isSpecial,
      rating: rating ?? this.rating,
      allergens: allergens ?? this.allergens,
      isAvailable: isAvailable ?? this.isAvailable,
      preparationTime: preparationTime ?? this.preparationTime,
    );
  }
}
