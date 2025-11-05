import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';

/// Repository contract for Order Items domain
/// Maps create to: POST /orderItems
abstract class OrderItemRepository {
  Future<Either<NetworkExceptions, ApiOrderItem>> addOrderItem({
    required String orderItemId,
    required String orderId,
    required String foodId,
    required int quantity,
  });
}


