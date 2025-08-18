import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/food.dart';

abstract class FoodRepository {
  /// Fetch all food items with pagination
  Future<Either<NetworkExceptions, FoodResponse>> getAllFoods({required int page, required int limit});
  
  /// Fetch food items by category with pagination
  Future<Either<NetworkExceptions, FoodResponse>> getFoodsByCategory(String category, {required int page, required int limit});
  
  /// Fetch food items by search query with pagination
  Future<Either<NetworkExceptions, FoodResponse>> searchFoods(String query, {required int page, required int limit});
  
  /// Fetch food item by ID
  Future<Either<NetworkExceptions, Food?>> getFoodById(String foodId);
}
