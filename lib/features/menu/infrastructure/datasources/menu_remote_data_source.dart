import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/menu_category.dart';

abstract class MenuRemoteDataSource {
  /// Fetch all menu categories
  Future<List<MenuCategory>> getMenuCategories();
}

@Injectable(as: MenuRemoteDataSource)
class MenuRemoteDataSourceImpl implements MenuRemoteDataSource {
  @override
  Future<List<MenuCategory>> getMenuCategories() async {
    try {
      final response = await getIt<HttpService>().client(requireAuth: true).get('/menu-categories');
      
      // Handle the response based on the API structure
      if (response.data is List) {
        // Direct list response: ["Lunch", "Breakfast"]
        final categoriesList = response.data as List;
        return categoriesList.map((categoryName) => MenuCategory.fromString(categoryName)).toList();
      } else if (response.data is Map<String, dynamic>) {
        // Object response with categories field
        final MenuCategoryResponse categoryResponse = MenuCategoryResponse.fromJson(response.data);
        return categoryResponse.toMenuCategories();
      }
      
      return [];
    } on DioException {
      rethrow;
    }
  }
}
