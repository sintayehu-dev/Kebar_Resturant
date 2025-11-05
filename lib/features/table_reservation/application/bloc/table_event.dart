part of 'table_bloc.dart';

@freezed
class TableEvent with _$TableEvent {
  const factory TableEvent.fetchTables({int? page, int? limit}) = FetchTables;
  const factory TableEvent.loadMoreTables() = LoadMoreTables;
  const factory TableEvent.refreshTables({int? limit}) = RefreshTables;
  const factory TableEvent.fetchAvailableTables({int? page, int? limit}) = FetchAvailableTables;
  const factory TableEvent.getTableById(String tableId) = GetTableById;
}


