import 'package:equatable/equatable.dart';

class FavoriteItem extends Equatable {
  const FavoriteItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl,
    required this.rating,
  });

  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String? imageUrl;
  final double rating;

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        price,
        category,
        imageUrl,
        rating,
      ];
}
