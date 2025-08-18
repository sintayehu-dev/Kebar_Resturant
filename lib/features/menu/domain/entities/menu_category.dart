import 'package:freezed_annotation/freezed_annotation.dart';

part 'menu_category.freezed.dart';
part 'menu_category.g.dart';

@freezed
class MenuCategory with _$MenuCategory {
  const factory MenuCategory({
    required String name,
    String? description,
    String? imageUrl,
    int? sortOrder,
    bool? isActive,
  }) = _MenuCategory;

  const MenuCategory._();

  factory MenuCategory.fromJson(Map<String, dynamic> json) => _$MenuCategoryFromJson(json);

  // Create MenuCategory from string (for simple category names)
  factory MenuCategory.fromString(String categoryName) {
    return MenuCategory(name: categoryName);
  }
}

@freezed
class MenuCategoryResponse with _$MenuCategoryResponse {
  const factory MenuCategoryResponse({
    required List<String> categories,
  }) = _MenuCategoryResponse;

  const MenuCategoryResponse._();

  factory MenuCategoryResponse.fromJson(Map<String, dynamic> json) => _$MenuCategoryResponseFromJson(json);

  // Create MenuCategoryResponse from list (for direct list responses)
  factory MenuCategoryResponse.fromList(List<dynamic> list) {
    return MenuCategoryResponse(
      categories: list.cast<String>(),
    );
  }

  // Helper method to convert string list to MenuCategory list
  List<MenuCategory> toMenuCategories() {
    return categories.map((categoryName) => MenuCategory.fromString(categoryName)).toList();
  }
}
