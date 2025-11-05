import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';
import 'package:kebar_restaurant/features/orders/domain/repositories/order_item_repository.dart';
import 'package:kebar_restaurant/features/orders/infrastructure/datasources/order_item_remote_data_source.dart';

@Injectable(as: OrderItemRepository)
class OrderItemRepositoryImpl implements OrderItemRepository {
  OrderItemRepositoryImpl(this._remote);

  final OrderItemRemoteDataSource _remote;

  @override
  Future<Either<NetworkExceptions, ApiOrderItem>> addOrderItem({
    required String orderItemId,
    required String orderId,
    required String foodId,
    required int quantity,
  }) async {
    try {
      final item = await _remote.addOrderItem(
        orderItemId: orderItemId,
        orderId: orderId,
        foodId: foodId,
        quantity: quantity,
      );
      return Right(item);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }
}


