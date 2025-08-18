import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/food.dart';

abstract class FoodRemoteDataSource {
  /// Fetch all food items
  Future<List<Food>> getAllFoods();
  
  /// Fetch food items by category
  Future<List<Food>> getFoodsByCategory(String category);
  
  /// Fetch food items by search query
  Future<List<Food>> searchFoods(String query);
  
  /// Fetch food item by ID
  Future<Food?> getFoodById(String foodId);
}

@Injectable(as: FoodRemoteDataSource)
class FoodRemoteDataSourceImpl implements FoodRemoteDataSource {
  @override
  Future<List<Food>> getAllFoods() async {
    try {
      final response = await getIt<HttpService>().client(requireAuth: true).get('/foods');
      
      // Debug logging
      print('Food API Response: ${response.data}');
      print('Response type: ${response.data.runtimeType}');
      
      if (response.data is List) {
        // Handle direct list response like ["Lunch", "Breakfast"]
        print('Processing as List response');
        final FoodResponse foodResponse = FoodResponse.fromList(response.data);
        print('Parsed foods count: ${foodResponse.foods.length}');
        return foodResponse.foods;
      } else if (response.data is Map<String, dynamic>) {
        // Handle object response with foods key
        print('Processing as Map response');
        final FoodResponse foodResponse = FoodResponse.fromJson(response.data);
        print('Parsed foods count: ${foodResponse.foods.length}');
        return foodResponse.foods;
      }
      print('No valid response format found');
      return [];
    } on DioException catch (e) {
      print('DioException in getAllFoods: ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error in getAllFoods: $e');
      rethrow;
    }
  }

  @override
  Future<List<Food>> getFoodsByCategory(String category) async {
    try {
      final response = await getIt<HttpService>().client(requireAuth: true).get(
        '/foods',
        queryParameters: {'category': category},
      );
      
      if (response.data is List) {
        // Handle direct list response
        final FoodResponse foodResponse = FoodResponse.fromList(response.data);
        return foodResponse.foods;
      } else if (response.data is Map<String, dynamic>) {
        // Handle object response with foods key
        final FoodResponse foodResponse = FoodResponse.fromJson(response.data);
        return foodResponse.foods;
      }
      return [];
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<List<Food>> searchFoods(String query) async {
    try {
      final response = await getIt<HttpService>().client(requireAuth: true).get(
        '/foods',
        queryParameters: {'search': query},
      );
      
      if (response.data is List) {
        // Handle direct list response
        final FoodResponse foodResponse = FoodResponse.fromList(response.data);
        return foodResponse.foods;
      } else if (response.data is Map<String, dynamic>) {
        // Handle object response with foods key
        final FoodResponse foodResponse = FoodResponse.fromJson(response.data);
        return foodResponse.foods;
      }
      return [];
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<Food?> getFoodById(String foodId) async {
    try {
      final response = await getIt<HttpService>().client(requireAuth: true).get('/foods/$foodId');
      
      if (response.data is Map<String, dynamic>) {
        return Food.fromJson(response.data);
      }
      return null;
    } on DioException {
      rethrow;
    }
  }
}
