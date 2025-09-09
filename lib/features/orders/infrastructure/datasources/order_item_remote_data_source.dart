import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';

abstract class OrderItemRemoteDataSource {
  /// POST /orderItems
  Future<ApiOrderItem> addOrderItem({
    required String orderItemId,
    required String orderId,
    required String foodId,
    required int quantity,
  });
}

@Injectable(as: OrderItemRemoteDataSource)
class OrderItemRemoteDataSourceImpl implements OrderItemRemoteDataSource {
  @override
  Future<ApiOrderItem> addOrderItem({
    required String orderItemId,
    required String orderId,
    required String foodId,
    required int quantity,
  }) async {
    try {
      final client = getIt<HttpService>().client(requireAuth: true);

      final payload = <String, dynamic>{
        'order_item_id': orderItemId,
        'order_id': orderId,
        'food_id': foodId,
        'quantity': quantity,
      };

      final Response response = await client.post(
        '/orderItems',
        data: payload,
      );

      if (response.data is Map<String, dynamic>) {
        return ApiOrderItem.fromJson(response.data as Map<String, dynamic>);
      }

      if (response.data is Map) {
        final map = Map<String, dynamic>.from(response.data as Map);
        return ApiOrderItem.fromJson(map);
      }

      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Unexpected response format when creating order item',
      );
    } on DioException {
      rethrow;
    }
  }
}


