import 'dart:developer' as developer;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/app_connectivity.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/invoice/domain/entities/invoice.dart';
import 'package:kebar_restaurant/features/invoice/domain/repositories/invoice_repository.dart';

part 'invoice_event.dart';
part 'invoice_state.dart';
part 'invoice_bloc.freezed.dart';

@injectable
class InvoiceBloc extends Bloc<InvoiceEvent, InvoiceState> {
  InvoiceBloc(this._repository) : super(InvoiceState.initial()) {
    on<InvoiceFetchRequested>(_onFetch);
    on<InvoiceLoadMoreRequested>(_onLoadMore);
    on<InvoiceRefreshRequested>(_onRefresh);
  }

  final InvoiceRepository _repository;

  Future<void> _onFetch(InvoiceFetchRequested event, Emitter<InvoiceState> emit) async {
    developer.log('Fetch invoices page=${event.page} limit=${event.limit}', name: 'InvoiceBloc');
    if (state.isLoading && state.invoices.isNotEmpty) return;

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

    final result = await _repository.getUserInvoices(page: page, limit: limit);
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
          invoices: response.invoices,
        ));
      },
    );
  }

  Future<void> _onLoadMore(InvoiceLoadMoreRequested event, Emitter<InvoiceState> emit) async {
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

    final result = await _repository.getUserInvoices(page: nextPage, limit: limit);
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
          invoices: [...state.invoices, ...response.invoices],
        ));
      },
    );
  }

  Future<void> _onRefresh(InvoiceRefreshRequested event, Emitter<InvoiceState> emit) async {
    add(InvoiceFetchRequested(page: 1, limit: event.limit ?? state.pageSize));
  }
}


