part of 'table_bloc.dart';

@freezed
class TableState with _$TableState {
  const factory TableState({
    @Default([]) List<TableEntity> tables,
    TableEntity? selectedTable,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasError,
    @Default('') String errorMessage,
    TablesPagination? pagination,
    @Default(1) int currentPage,
    @Default(5) int pageSize,
    @Default(false) bool hasReachedMax,
    @Default(false) bool availableOnly,
  }) = _TableState;

  factory TableState.initial() => const TableState();
}


