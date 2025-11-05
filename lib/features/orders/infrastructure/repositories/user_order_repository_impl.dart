import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';
import 'package:kebar_restaurant/features/orders/domain/repositories/user_order_repository.dart';
import 'package:kebar_restaurant/features/orders/infrastructure/datasources/user_order_remote_data_source.dart';

@Injectable(as: UserOrderRepository)
class UserOrderRepositoryImpl implements UserOrderRepository {
  UserOrderRepositoryImpl(this._remote);

  final UserOrderRemoteDataSource _remote;

  @override
  Future<Either<NetworkExceptions, UserOrdersResponse>> getUserOrders({int? page, int? limit}) async {
    try {
      final response = await _remote.getUserOrders(page: page ?? 1, limit: limit ?? 10);
      return Right(response);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, UserOrder>> getOrderById(String orderId) async {
    try {
      final order = await _remote.getOrderById(orderId);
      return Right(order);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<ApiOrderItem>>> getOrderItems(String orderId) async {
    try {
      final items = await _remote.getOrderItems(orderId);
      return Right(items);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }
}


