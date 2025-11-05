import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/app_connectivity.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';
import 'package:kebar_restaurant/features/orders/domain/repositories/order_repository.dart';
 import 'package:kebar_restaurant/features/orders/domain/repositories/order_item_repository.dart';

part 'order_event.dart';
part 'order_state.dart';
part 'order_bloc.freezed.dart';

@injectable
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc(this._orderRepository, this._orderItemRepository) : super(OrderState.initial()) {
    on<CreateOrderRequested>(_onCreateOrderRequested);
    on<ResetOrderState>(_onReset);
    on<AddOrderItemRequested>(_onAddOrderItemRequested);
  }

  final OrderRepository _orderRepository;
  final OrderItemRepository _orderItemRepository;

  Future<void> _onCreateOrderRequested(
    CreateOrderRequested event,
    Emitter<OrderState> emit,
  ) async {
    final connected = await AppConnectivity.connectivity();
    if (!connected) {
      emit(state.copyWith(
        isSubmitting: false,
        hasError: true,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    emit(state.copyWith(isSubmitting: true, hasError: false, errorMessage: ''));

    final result = await _orderRepository.createOrder(
      orderId: event.orderId,
      tableId: event.tableId,
      orderTotal: event.orderTotal,
      extra: event.extra,
    );

    await result.fold(
      (failure) async => emit(state.copyWith(
        isSubmitting: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (apiOrder) async => emit(state.copyWith(
        isSubmitting: false,
        hasError: false,
        errorMessage: '',
        createdOrder: apiOrder,
        lastCreatedOrderId: apiOrder.orderId,
      )),
    );
  }

  void _onReset(ResetOrderState event, Emitter<OrderState> emit) {
    emit(OrderState.initial());
  }

  Future<void> _onAddOrderItemRequested(
    AddOrderItemRequested event,
    Emitter<OrderState> emit,
  ) async {
    final connected = await AppConnectivity.connectivity();
    if (!connected) {
      emit(state.copyWith(
        isAddingItem: false,
        addItemHasError: true,
        addItemErrorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    emit(state.copyWith(
      isAddingItem: true,
      addItemHasError: false,
      addItemErrorMessage: '',
    ));

    final result = await _orderItemRepository.addOrderItem(
      orderItemId: event.orderItemId,
      orderId: event.orderId,
      foodId: event.foodId,
      quantity: event.quantity,
    );

    await result.fold(
      (failure) async => emit(state.copyWith(
        isAddingItem: false,
        addItemHasError: true,
        addItemErrorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (_) async => emit(state.copyWith(
        isAddingItem: false,
        addItemHasError: false,
        addItemErrorMessage: '',
      )),
    );
  }
}


