import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/food.dart';
import 'package:kebar_restaurant/features/menu/domain/repositories/food_repository.dart';
import 'package:kebar_restaurant/features/menu/infrastructure/datasources/food_remote_data_source.dart';

@Injectable(as: FoodRepository)
class FoodRepositoryImpl implements FoodRepository {
  final FoodRemoteDataSource _remoteDataSource;

  FoodRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<NetworkExceptions, List<Food>>> getAllFoods() async {
    try {
      final foods = await _remoteDataSource.getAllFoods();
      return Right(foods);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<Food>>> getFoodsByCategory(String category) async {
    try {
      final foods = await _remoteDataSource.getFoodsByCategory(category);
      return Right(foods);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<Food>>> searchFoods(String query) async {
    try {
      final foods = await _remoteDataSource.searchFoods(query);
      return Right(foods);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, Food?>> getFoodById(String foodId) async {
    try {
      final food = await _remoteDataSource.getFoodById(foodId);
      return Right(food);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }
}
