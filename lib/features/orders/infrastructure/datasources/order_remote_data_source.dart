import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';

abstract class OrderRemoteDataSource {
  /// POST /orders
  Future<ApiOrder> createOrder({
    required String orderId,
    String? tableId,
    double? orderTotal,
    Map<String, dynamic>? extra,
  });
}

@Injectable(as: OrderRemoteDataSource)
class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  @override
  Future<ApiOrder> createOrder({
    required String orderId,
    String? tableId,
    double? orderTotal,
    Map<String, dynamic>? extra,
  }) async {
    try {
      final client = getIt<HttpService>().client(requireAuth: true);

      final payload = <String, dynamic>{
        'order_id': orderId,
        if (tableId != null) 'table_id': tableId,
        if (orderTotal != null) 'order_total': orderTotal,
        if (extra != null) ...extra,
      };

      final Response response = await client.post(
        '/orders',
        data: payload,
      );

      if (response.data is Map<String, dynamic>) {
        return ApiOrder.fromJson(response.data as Map<String, dynamic>);
      }

      // If backend wraps data or returns non-Map, try to coerce
      if (response.data is Map) {
        final map = Map<String, dynamic>.from(response.data as Map);
        return ApiOrder.fromJson(map);
      }

      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Unexpected response format when creating order',
      );
    } on DioException {
      rethrow;
    }
  }
}


