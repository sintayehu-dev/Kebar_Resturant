import 'package:freezed_annotation/freezed_annotation.dart';

part 'food.freezed.dart';
part 'food.g.dart';

@freezed
class Food with _$Food {
  const factory Food({
    required int id,
    String? name,
    required double price,
    @JsonKey(name: 'food_image') String? foodImage,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'food_id') String? foodId,
    @JsonKey(name: 'menu_id') String? menuId,
  }) = _Food;

  const Food._();

  factory Food.fromJson(Map<String, dynamic> json) => _$FoodFromJson(json);
}

class FoodResponse {
  const FoodResponse({required this.foods});

  final List<Food> foods;

  factory FoodResponse.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('foods')) {
      final foodsList = json['foods'] as List;
      final foods = foodsList
          .map((foodJson) => Food.fromJson(foodJson as Map<String, dynamic>))
          .toList();
      return FoodResponse(foods: foods);
    }
    return const FoodResponse(foods: []);
  }

  factory FoodResponse.fromList(List<dynamic> list) {
    final foods = list
        .map((foodJson) => Food.fromJson(foodJson as Map<String, dynamic>))
        .toList();
    return FoodResponse(foods: foods);
  }
}
