part of 'order_bloc.dart';

@freezed
class OrderEvent with _$OrderEvent {
  const factory OrderEvent.createOrderRequested({
    required String orderId,
    String? tableId,
    double? orderTotal,
    Map<String, dynamic>? extra,
  }) = CreateOrderRequested;

  const factory OrderEvent.resetOrderState() = ResetOrderState;

  // Add a single item to an order (POST /orderItems)
  const factory OrderEvent.addOrderItemRequested({
    required String orderItemId,
    required String orderId,
    required String foodId,
    required int quantity,
  }) = AddOrderItemRequested;
}


