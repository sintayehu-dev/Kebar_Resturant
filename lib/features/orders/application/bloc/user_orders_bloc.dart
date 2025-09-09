import 'dart:developer' as developer;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/app_connectivity.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/orders/domain/entities/order.dart';
import 'package:kebar_restaurant/features/orders/domain/repositories/user_order_repository.dart';

part 'user_orders_event.dart';
part 'user_orders_state.dart';
part 'user_orders_bloc.freezed.dart';

@injectable
class UserOrdersBloc extends Bloc<UserOrdersEvent, UserOrdersState> {
  UserOrdersBloc(this._repository) : super(UserOrdersState.initial()) {
    on<UserOrdersFetchRequested>(_onFetch);
    on<UserOrdersLoadMoreRequested>(_onLoadMore);
    on<UserOrdersRefreshRequested>(_onRefresh);
    on<UserOrderItemsFetchRequested>(_onFetchItems);
  }

  final UserOrderRepository _repository;

  Future<void> _onFetch(UserOrdersFetchRequested event, Emitter<UserOrdersState> emit) async {
    developer.log('Fetch user orders page=${event.page} limit=${event.limit}', name: 'UserOrdersBloc');
    if (state.isLoading && state.orders.isNotEmpty) return;

    final connected = await AppConnectivity.connectivity();
    if (!connected) {
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    final int page = event.page ?? state.currentPage;
    final int limit = event.limit ?? state.pageSize;
    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _repository.getUserOrders(page: page, limit: limit);
    await result.fold(
      (failure) async => emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (response) async {
        emit(state.copyWith(
          isLoading: false,
          hasError: false,
          errorMessage: '',
          currentPage: response.pagination.page,
          pageSize: limit,
          hasReachedMax: !response.pagination.hasNext,
          pagination: response.pagination,
          orders: response.orders,
        ));
      },
    );
  }

  Future<void> _onLoadMore(UserOrdersLoadMoreRequested event, Emitter<UserOrdersState> emit) async {
    if (state.isLoadingMore || state.hasReachedMax) return;

    final connected = await AppConnectivity.connectivity();
    if (!connected) {
      emit(state.copyWith(
        isLoadingMore: false,
        hasError: true,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    emit(state.copyWith(isLoadingMore: true, hasError: false, errorMessage: ''));
    final nextPage = state.currentPage + 1;
    final limit = state.pageSize;

    final result = await _repository.getUserOrders(page: nextPage, limit: limit);
    await result.fold(
      (failure) async => emit(state.copyWith(
        isLoadingMore: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (response) async {
        emit(state.copyWith(
          isLoadingMore: false,
          hasError: false,
          errorMessage: '',
          currentPage: nextPage,
          hasReachedMax: !response.pagination.hasNext,
          pagination: response.pagination,
          orders: [...state.orders, ...response.orders],
        ));
      },
    );
  }

  Future<void> _onRefresh(UserOrdersRefreshRequested event, Emitter<UserOrdersState> emit) async {
    add(UserOrdersFetchRequested(page: 1, limit: event.limit ?? state.pageSize));
  }

  Future<void> _onFetchItems(UserOrderItemsFetchRequested event, Emitter<UserOrdersState> emit) async {
    // Optional: fetch items for a specific order when required (detail page)
    final result = await _repository.getOrderItems(event.orderId);
    await result.fold(
      (failure) async {
        // Keep general order list state; surface error transiently if needed
        developer.log('Failed fetching items for ${event.orderId}: ${NetworkExceptions.getRawErrorMessage(failure)}', name: 'UserOrdersBloc');
      },
      (items) async {
        developer.log('Fetched ${items.length} items for ${event.orderId}', name: 'UserOrdersBloc');
      },
    );
  }
}


