part of 'user_orders_bloc.dart';

@freezed
class UserOrdersState with _$UserOrdersState {
  const factory UserOrdersState({
    @Default(<UserOrder>[]) List<UserOrder> orders,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasError,
    @Default('') String errorMessage,
    UserOrdersPagination? pagination,
    @Default(1) int currentPage,
    @Default(5) int pageSize,
    @Default(false) bool hasReachedMax,
  }) = _UserOrdersState;

  factory UserOrdersState.initial() => const UserOrdersState();
}


