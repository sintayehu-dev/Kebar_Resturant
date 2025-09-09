import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/table_reservation/domain/entities/tables/table_api_models.dart';

abstract class TableRepository {
  /// Fetch all tables with pagination
  Future<Either<NetworkExceptions, TablesResponse>> getAllTables({required int page, required int limit});

  /// Fetch a table by its external table_id
  Future<Either<NetworkExceptions, TableEntity?>> getTableByTableId(String tableId);

  /// Fetch available tables (may or may not be paginated depending on API)
  Future<Either<NetworkExceptions, List<TableEntity>>> getAvailableTables({int? page, int? limit});
}


