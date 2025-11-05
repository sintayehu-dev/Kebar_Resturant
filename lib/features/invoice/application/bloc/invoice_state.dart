part of 'invoice_bloc.dart';

@freezed
class InvoiceState with _$InvoiceState {
  const factory InvoiceState({
    required List<ApiInvoice> invoices,
    required ApiInvoicesPagination? pagination,
    required bool isLoading,
    required bool isLoadingMore,
    required bool hasError,
    required String errorMessage,
    required int currentPage,
    required int pageSize,
    required bool hasReachedMax,
  }) = _InvoiceState;

  factory InvoiceState.initial() => const InvoiceState(
        invoices: [],
        pagination: null,
        isLoading: false,
        isLoadingMore: false,
        hasError: false,
        errorMessage: '',
        currentPage: 1,
        pageSize: 10,
        hasReachedMax: false,
      );
}


