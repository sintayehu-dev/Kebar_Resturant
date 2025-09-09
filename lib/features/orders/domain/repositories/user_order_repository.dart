import 'package:dartz/dartz.dart';
import '../../../../core/handlers/network_exceptions.dart';
import '../entities/order.dart';

/// Repository interface for user order operations
abstract class UserOrderRepository {
  /// Get user's order history
  /// Returns a list of orders for the current user
  Future<Either<NetworkExceptions, UserOrdersResponse>> getUserOrders({
    int? page,
    int? limit,
  });

  /// Get a specific order by order ID
  /// Returns the order details including order items
  Future<Either<NetworkExceptions, UserOrder>> getOrderById(String orderId);

  /// Get order items for a specific order
  /// Returns list of order items for the given order ID
  Future<Either<NetworkExceptions, List<ApiOrderItem>>> getOrderItems(String orderId);
}
