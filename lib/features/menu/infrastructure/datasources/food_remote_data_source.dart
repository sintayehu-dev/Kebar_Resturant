import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/food.dart';

abstract class FoodRemoteDataSource {
  /// Fetch all food items with pagination
  Future<FoodResponse> getAllFoods({required int page, required int limit});
  
  /// Fetch food items by category with pagination
  Future<FoodResponse> getFoodsByCategory(String category, {required int page, required int limit});
  
  /// Fetch food items by search query with pagination
  Future<FoodResponse> searchFoods(String query, {required int page, required int limit});
  
  /// Fetch food item by ID
  Future<Food?> getFoodById(String foodId);
}

@Injectable(as: FoodRemoteDataSource)
class FoodRemoteDataSourceImpl implements FoodRemoteDataSource {
  @override
  Future<FoodResponse> getAllFoods({required int page, required int limit}) async {
    try {
      final response = await getIt<HttpService>()
          .client(requireAuth: true)
          .get('/foods?page=$page&limit=$limit');
      
      // Debug logging
      print('Food API Response: ${response.data}');
      print('Response type: ${response.data.runtimeType}');
      
      if (response.data is Map<String, dynamic>) {
        // Handle paginated response with data and pagination
        print('Processing as paginated response');
        final FoodResponse foodResponse = FoodResponse.fromJson(response.data);
        print('Parsed foods count: ${foodResponse.foods.length}');
        return foodResponse;
      } else if (response.data is List) {
        // Handle legacy list response
        print('Processing as legacy List response');
        final LegacyFoodResponse foodResponse = LegacyFoodResponse.fromList(response.data);
        print('Parsed foods count: ${foodResponse.foods.length}');
        // Create a pagination object for legacy responses
        final pagination = Pagination(
          page: page,
          limit: limit,
          total: foodResponse.foods.length,
          totalPages: (foodResponse.foods.length / limit).ceil(),
          hasNext: false,
          hasPrev: page > 1,
          nextPage: null,
          prevPage: page > 1 ? page - 1 : null,
        );
        return FoodResponse(data: foodResponse.foods, pagination: pagination);
      }
      print('No valid response format found');
      // Create empty response with pagination
      final pagination = Pagination(
        page: page,
        limit: limit,
        total: 0,
        totalPages: 0,
        hasNext: false,
        hasPrev: false,
        nextPage: null,
        prevPage: null,
      );
      return FoodResponse(data: [], pagination: pagination);
    } on DioException catch (e) {
      print('DioException in getAllFoods: ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error in getAllFoods: $e');
      rethrow;
    }
  }

  @override
  Future<FoodResponse> getFoodsByCategory(String category, {required int page, required int limit}) async {
    try {
      final response = await getIt<HttpService>().client(requireAuth: true).get(
        '/foods/category/$category?page=$page&limit=$limit',
      );
      
      // Debug logging
      print('Food by Category API Response: ${response.data}');
      print('Response type: ${response.data.runtimeType}');
      
      if (response.data is Map<String, dynamic>) {
        // Handle paginated response with data and pagination
        print('Processing as paginated response');
        final FoodResponse foodResponse = FoodResponse.fromJson(response.data);
        print('Parsed foods count: ${foodResponse.foods.length}');
        return foodResponse;
      } else if (response.data is List) {
        // Handle legacy list response
        print('Processing as legacy List response');
        final LegacyFoodResponse foodResponse = LegacyFoodResponse.fromList(response.data);
        print('Parsed foods count: ${foodResponse.foods.length}');
        // Create a pagination object for legacy responses
        final pagination = Pagination(
          page: page,
          limit: limit,
          total: foodResponse.foods.length,
          totalPages: (foodResponse.foods.length / limit).ceil(),
          hasNext: false,
          hasPrev: page > 1,
          nextPage: null,
          prevPage: page > 1 ? page - 1 : null,
        );
        return FoodResponse(data: foodResponse.foods, pagination: pagination);
      }
      print('No valid response format found');
      // Create empty response with pagination
      final pagination = Pagination(
        page: page,
        limit: limit,
        total: 0,
        totalPages: 0,
        hasNext: false,
        hasPrev: false,
        nextPage: null,
        prevPage: null,
      );
      return FoodResponse(data: [], pagination: pagination);
    } on DioException catch (e) {
      print('DioException in getFoodsByCategory: ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error in getFoodsByCategory: $e');
      rethrow;
    }
  }

  @override
  Future<FoodResponse> searchFoods(String query, {required int page, required int limit}) async {
    try {
      final response = await getIt<HttpService>()
          .client(requireAuth: true)
          .get(
        '/foods/search',
        queryParameters: {
          'q': query,
          'page': page,
          'limit': limit,
        },
      );
      
      if (response.data is Map<String, dynamic>) {
        // Handle paginated response with data and pagination
        final FoodResponse foodResponse = FoodResponse.fromJson(response.data);
        return foodResponse;
      } else if (response.data is List) {
        // Handle legacy list response (unlikely for search, but safe fallback)
        final LegacyFoodResponse foodResponse = LegacyFoodResponse.fromList(response.data);
        // Create a pagination object for legacy responses
        final pagination = Pagination(
          page: page,
          limit: limit,
          total: foodResponse.foods.length,
          totalPages: (foodResponse.foods.length / limit).ceil(),
          hasNext: false,
          hasPrev: page > 1,
          nextPage: null,
          prevPage: page > 1 ? page - 1 : null,
        );
        return FoodResponse(data: foodResponse.foods, pagination: pagination);
      }
      // Create empty response with pagination
      final pagination = Pagination(
        page: page,
        limit: limit,
        total: 0,
        totalPages: 0,
        hasNext: false,
        hasPrev: false,
        nextPage: null,
        prevPage: null,
      );
      return FoodResponse(data: [], pagination: pagination);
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
