import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/menu_category.dart';

abstract class MenuCategoryRepository {
  /// Fetch all menu categories from the API
  /// Returns either a list of menu categories or a network exception
  Future<Either<NetworkExceptions, List<MenuCategory>>> getMenuCategories();
  
  /// Fetch menu categories with optional filtering
  /// Returns either a list of menu categories or a network exception
  Future<Either<NetworkExceptions, List<MenuCategory>>> getMenuCategoriesByFilter({
    bool? isActive,
    String? searchQuery,
  });
  
  /// Get a specific menu category by name
  /// Returns either a menu category or a network exception
  Future<Either<NetworkExceptions, MenuCategory?>> getMenuCategoryByName(String name);
}
