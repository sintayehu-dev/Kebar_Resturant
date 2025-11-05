import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/table_reservation/domain/entities/tables/table_api_models.dart';

abstract class TableRemoteDataSource {
  /// Fetch all tables with pagination
  Future<TablesResponse> getAllTables({required int page, required int limit});

  /// Fetch a table by its external table_id
  Future<TableEntity?> getTableByTableId(String tableId);

  /// Fetch available tables (may or may not be paginated depending on API)
  Future<List<TableEntity>> getAvailableTables({int? page, int? limit});
}

@Injectable(as: TableRemoteDataSource)
class TableRemoteDataSourceImpl implements TableRemoteDataSource {
  @override
  Future<TablesResponse> getAllTables({required int page, required int limit}) async {
    try {
      final response = await getIt<HttpService>()
          .client(requireAuth: true)
          .get('/tables', queryParameters: {'page': page, 'limit': limit});

      if (response.data is Map<String, dynamic>) {
        return TablesResponse.fromJson(response.data);
      } else if (response.data is List) {
        final legacy = LegacyTablesResponse.fromList(response.data);
        final pagination = TablesPagination(
          page: page,
          limit: limit,
          total: legacy.tables.length,
          totalPages: (legacy.tables.length / limit).ceil(),
          hasNext: false,
          hasPrev: page > 1,
          nextPage: null,
          prevPage: page > 1 ? page - 1 : null,
        );
        return TablesResponse(data: legacy.tables, pagination: pagination);
      }
      final pagination = TablesPagination(
        page: page,
        limit: limit,
        total: 0,
        totalPages: 0,
        hasNext: false,
        hasPrev: false,
        nextPage: null,
        prevPage: null,
      );
      return TablesResponse(data: const [], pagination: pagination);
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<TableEntity?> getTableByTableId(String tableId) async {
    try {
      final response = await getIt<HttpService>()
          .client(requireAuth: true)
          .get('/tables/$tableId');

      if (response.data is Map<String, dynamic>) {
        return TableEntity.fromJson(response.data);
      }
      return null;
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<List<TableEntity>> getAvailableTables({int? page, int? limit}) async {
    try {
      final response = await getIt<HttpService>()
          .client(requireAuth: true)
          .get('/available-tables', queryParameters: {
        if (page != null) 'page': page,
        if (limit != null) 'limit': limit,
      });

      if (response.data is Map<String, dynamic>) {
        // Some backends return same shape as /tables
        final parsed = TablesResponse.fromJson(response.data);
        return parsed.data;
      } else if (response.data is List) {
        final legacy = LegacyTablesResponse.fromList(response.data);
        return legacy.tables;
      }
      return const [];
    } on DioException {
      rethrow;
    }
  }
}


