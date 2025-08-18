import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/menu_category.dart';
import 'package:kebar_restaurant/features/menu/domain/repositories/menu_category_repository.dart';
import 'package:kebar_restaurant/features/menu/infrastructure/datasources/menu_remote_data_source.dart';

@Injectable(as: MenuCategoryRepository)
class MenuRepositoryImpl implements MenuCategoryRepository {
  final MenuRemoteDataSource _remoteDataSource;

  MenuRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<NetworkExceptions, List<MenuCategory>>> getMenuCategories() async {
    try {
      final categories = await _remoteDataSource.getMenuCategories();
      return Right(categories);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<MenuCategory>>> getMenuCategoriesByFilter({
    bool? isActive,
    String? searchQuery,
  }) async {
    try {
      // For now, we'll use the basic getMenuCategories method
      // In the future, you can add filtering logic here or extend the remote data source
      final categories = await _remoteDataSource.getMenuCategories();
      
      // Apply filters locally if needed
      var filteredCategories = categories;
      
      if (isActive != null) {
        filteredCategories = filteredCategories.where((cat) => cat.isActive == isActive).toList();
      }
      
      if (searchQuery != null && searchQuery.isNotEmpty) {
        filteredCategories = filteredCategories
            .where((cat) => cat.name.toLowerCase().contains(searchQuery.toLowerCase()))
            .toList();
      }
      
      return Right(filteredCategories);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, MenuCategory?>> getMenuCategoryByName(String name) async {
    try {
      final categories = await _remoteDataSource.getMenuCategories();
      MenuCategory? foundCategory;
      
      try {
        foundCategory = categories.firstWhere(
          (cat) => cat.name.toLowerCase() == name.toLowerCase(),
        );
      } catch (e) {
        // Category not found, return null
        foundCategory = null;
      }
      
      return Right(foundCategory);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }
}
