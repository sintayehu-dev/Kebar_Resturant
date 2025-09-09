import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';
import 'package:kebar_restaurant/features/orders/domain/repositories/order_repository.dart';
import 'package:kebar_restaurant/features/orders/infrastructure/datasources/order_remote_data_source.dart';

@Injectable(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl(this._remote);

  final OrderRemoteDataSource _remote;

  @override
  Future<Either<NetworkExceptions, ApiOrder>> createOrder({
    required String orderId,
    String? tableId,
    double? orderTotal,
    Map<String, dynamic>? extra,
  }) async {
    try {
      final order = await _remote.createOrder(
        orderId: orderId,
        tableId: tableId,
        orderTotal: orderTotal,
        extra: extra,
      );
      return Right(order);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }
}


