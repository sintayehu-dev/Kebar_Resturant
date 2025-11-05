part of 'invoice_bloc.dart';

@freezed
class InvoiceEvent with _$InvoiceEvent {
  const factory InvoiceEvent.fetchRequested({int? page, int? limit}) = InvoiceFetchRequested;
  const factory InvoiceEvent.loadMoreRequested() = InvoiceLoadMoreRequested;
  const factory InvoiceEvent.refreshRequested({int? limit}) = InvoiceRefreshRequested;
}


