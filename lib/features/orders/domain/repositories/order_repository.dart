import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';

/// Repository contract for Orders domain (create-only)
abstract class OrderRepository {
  /// Create a new order header
  /// Maps to: POST /orders
  /// Returns the created ApiOrder (without items)
  Future<Either<NetworkExceptions, ApiOrder>> createOrder({
    required String orderId,
    String? tableId,
    double? orderTotal,
    Map<String, dynamic>? extra,
  });
}


