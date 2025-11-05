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

@freezed
class Pagination with _$Pagination {
  const factory Pagination({
    required int page,
    required int limit,
    required int total,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'has_next') required bool hasNext,
    @JsonKey(name: 'has_prev') required bool hasPrev,
    @JsonKey(name: 'next_page') int? nextPage,
    @JsonKey(name: 'prev_page') int? prevPage,
  }) = _Pagination;

  const Pagination._();

  factory Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);
}

@freezed
class FoodResponse with _$FoodResponse {
  const factory FoodResponse({
    required List<Food> data,
    required Pagination pagination,
  }) = _FoodResponse;

  const FoodResponse._();

  factory FoodResponse.fromJson(Map<String, dynamic> json) => _$FoodResponseFromJson(json);

  // Helper method to get foods list
  List<Food> get foods => data;
}

// Legacy support for non-paginated responses
class LegacyFoodResponse {
  const LegacyFoodResponse({required this.foods});

  final List<Food> foods;

  factory LegacyFoodResponse.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('foods')) {
      final foodsList = json['foods'] as List;
      final foods = foodsList
          .map((foodJson) => Food.fromJson(foodJson as Map<String, dynamic>))
          .toList();
      return LegacyFoodResponse(foods: foods);
    }
    return const LegacyFoodResponse(foods: []);
  }

  factory LegacyFoodResponse.fromList(List<dynamic> list) {
    final foods = list
        .map((foodJson) => Food.fromJson(foodJson as Map<String, dynamic>))
        .toList();
    return LegacyFoodResponse(foods: foods);
  }
}
