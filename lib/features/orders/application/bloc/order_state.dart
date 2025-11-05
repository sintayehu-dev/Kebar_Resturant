 part of 'order_bloc.dart';

@freezed
class OrderState with _$OrderState {
  const factory OrderState({
    @Default(false) bool isSubmitting,
    @Default(false) bool hasError,
    @Default('') String errorMessage,
    ApiOrder? createdOrder,
    String? lastCreatedOrderId,
    // track item-addition lifecycle
    @Default(false) bool isAddingItem,
    @Default(false) bool addItemHasError,
    @Default('') String addItemErrorMessage,
  }) = _OrderState;

  factory OrderState.initial() => const OrderState();
}


