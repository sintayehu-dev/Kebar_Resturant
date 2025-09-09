part of 'user_orders_bloc.dart';

@freezed
class UserOrdersEvent with _$UserOrdersEvent {
  const factory UserOrdersEvent.fetchRequested({int? page, int? limit}) = UserOrdersFetchRequested;
  const factory UserOrdersEvent.loadMoreRequested() = UserOrdersLoadMoreRequested;
  const factory UserOrdersEvent.refreshRequested({int? limit}) = UserOrdersRefreshRequested;
  const factory UserOrdersEvent.orderItemsFetchRequested({required String orderId}) = UserOrderItemsFetchRequested;
}


