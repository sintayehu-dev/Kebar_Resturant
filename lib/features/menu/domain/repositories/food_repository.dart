import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/food.dart';

abstract class FoodRepository {
  /// Fetch all food items
  Future<Either<NetworkExceptions, List<Food>>> getAllFoods();
  
  /// Fetch food items by category
  Future<Either<NetworkExceptions, List<Food>>> getFoodsByCategory(String category);
  
  /// Fetch food items by search query
  Future<Either<NetworkExceptions, List<Food>>> searchFoods(String query);
  
  /// Fetch food item by ID
  Future<Either<NetworkExceptions, Food?>> getFoodById(String foodId);
}
