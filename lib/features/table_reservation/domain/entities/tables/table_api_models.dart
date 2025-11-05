import 'package:freezed_annotation/freezed_annotation.dart';

part 'table_api_models.freezed.dart';
part 'table_api_models.g.dart';

@freezed
class TableEntity with _$TableEntity {
  const factory TableEntity({
    required int id,
    @JsonKey(name: 'table_id') required String tableId,
    @JsonKey(name: 'table_name') String? tableName,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _TableEntity;

  const TableEntity._();

  factory TableEntity.fromJson(Map<String, dynamic> json) => _$TableEntityFromJson(json);
}

@freezed
class TablesPagination with _$TablesPagination {
  const factory TablesPagination({
    required int page,
    required int limit,
    required int total,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'has_next') required bool hasNext,
    @JsonKey(name: 'has_prev') required bool hasPrev,
    @JsonKey(name: 'next_page') int? nextPage,
    @JsonKey(name: 'prev_page') int? prevPage,
  }) = _TablesPagination;

  const TablesPagination._();

  factory TablesPagination.fromJson(Map<String, dynamic> json) => _$TablesPaginationFromJson(json);
}

@freezed
class TablesResponse with _$TablesResponse {
  const factory TablesResponse({
    required List<TableEntity> data,
    required TablesPagination pagination,
  }) = _TablesResponse;

  const TablesResponse._();

  factory TablesResponse.fromJson(Map<String, dynamic> json) => _$TablesResponseFromJson(json);

  List<TableEntity> get tables => data;
}

// Legacy support for non-paginated responses
class LegacyTablesResponse {
  const LegacyTablesResponse({required this.tables});

  final List<TableEntity> tables;

  factory LegacyTablesResponse.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('data') && json['data'] is List) {
      final list = json['data'] as List;
      final items = list
          .map((e) => TableEntity.fromJson(e as Map<String, dynamic>))
          .toList();
      return LegacyTablesResponse(tables: items);
    }
    if (json.containsKey('tables')) {
      final list = json['tables'] as List;
      final items = list
          .map((e) => TableEntity.fromJson(e as Map<String, dynamic>))
          .toList();
      return LegacyTablesResponse(tables: items);
    }
    return const LegacyTablesResponse(tables: []);
  }

  factory LegacyTablesResponse.fromList(List<dynamic> list) {
    final items = list
        .map((e) => TableEntity.fromJson(e as Map<String, dynamic>))
        .toList();
    return LegacyTablesResponse(tables: items);
  }
}


