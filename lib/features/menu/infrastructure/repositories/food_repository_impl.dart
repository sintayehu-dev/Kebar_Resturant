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
  Future<Either<NetworkExceptions, FoodResponse>> getAllFoods({required int page, required int limit}) async {
    try {
      final foodResponse = await _remoteDataSource.getAllFoods(page: page, limit: limit);
      return Right(foodResponse);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, FoodResponse>> getFoodsByCategory(String category, {required int page, required int limit}) async {
    try {
      final foodResponse = await _remoteDataSource.getFoodsByCategory(category, page: page, limit: limit);
      return Right(foodResponse);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, FoodResponse>> searchFoods(String query, {required int page, required int limit}) async {
    try {
      final foodResponse = await _remoteDataSource.searchFoods(query, page: page, limit: limit);
      return Right(foodResponse);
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
