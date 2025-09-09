import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';

/// Remote data source for user orders
abstract class UserOrderRemoteDataSource {
  /// GET /user/orders?page=&limit=
  Future<UserOrdersResponse> getUserOrders({required int page, required int limit});

  /// GET /orders/:order_id
  Future<UserOrder> getOrderById(String orderId);

  /// GET /orders/:order_id/items
  Future<List<ApiOrderItem>> getOrderItems(String orderId);
}

@Injectable(as: UserOrderRemoteDataSource)
class UserOrderRemoteDataSourceImpl implements UserOrderRemoteDataSource {
  @override
  Future<UserOrdersResponse> getUserOrders({required int page, required int limit}) async {
    try {
      final client = getIt<HttpService>().client(requireAuth: true);
      final Response response = await client.get(
        '/user/orders',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );

      if (response.data is Map<String, dynamic>) {
        return UserOrdersResponse.fromJson(response.data as Map<String, dynamic>);
      }

      // If backend returns a bare list, adapt to expected shape
      if (response.data is List) {
        final list = (response.data as List)
            .map((e) => UserOrder.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
        final pagination = UserOrdersPagination(
          page: page,
          limit: limit,
          total: list.length,
          totalPages: (list.length / limit).ceil(),
          hasNext: false,
          hasPrev: page > 1,
          nextPage: null,
          prevPage: page > 1 ? page - 1 : null,
        );
        return UserOrdersResponse(data: list, pagination: pagination);
      }

      // Fallback empty
      final fallback = UserOrdersResponse(
        data: const [],
        pagination: UserOrdersPagination(
          page: page,
          limit: limit,
          total: 0,
          totalPages: 0,
          hasNext: false,
          hasPrev: false,
          nextPage: null,
          prevPage: null,
        ),
      );
      return fallback;
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<UserOrder> getOrderById(String orderId) async {
    try {
      final client = getIt<HttpService>().client(requireAuth: true);
      final Response response = await client.get('/orders/$orderId');
      if (response.data is Map<String, dynamic>) {
        return UserOrder.fromJson(response.data as Map<String, dynamic>);
      }
      if (response.data is Map) {
        final map = Map<String, dynamic>.from(response.data as Map);
        return UserOrder.fromJson(map);
      }
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Unexpected response format when fetching order by id',
      );
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<List<ApiOrderItem>> getOrderItems(String orderId) async {
    try {
      final client = getIt<HttpService>().client(requireAuth: true);
      final Response response = await client.get('/orders/$orderId/items');
      if (response.data is List) {
        return (response.data as List)
            .map((e) => ApiOrderItem.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      }
      if (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>)['data'] is List) {
        final list = (response.data as Map<String, dynamic>)['data'] as List;
        return list
            .map((e) => ApiOrderItem.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      }
      return const [];
    } on DioException {
      rethrow;
    }
  }
}


