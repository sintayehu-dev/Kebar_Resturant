import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/table_reservation/domain/entities/tables/table_api_models.dart';
import 'package:kebar_restaurant/features/table_reservation/domain/repositories/table_repository.dart';
import 'package:kebar_restaurant/features/table_reservation/infrastructure/datasources/table_remote_data_source.dart';

@Injectable(as: TableRepository)
class TableRepositoryImpl implements TableRepository {
  final TableRemoteDataSource _remoteDataSource;

  TableRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<NetworkExceptions, TablesResponse>> getAllTables({required int page, required int limit}) async {
    try {
      final response = await _remoteDataSource.getAllTables(page: page, limit: limit);
      return Right(response);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, TableEntity?>> getTableByTableId(String tableId) async {
    try {
      final table = await _remoteDataSource.getTableByTableId(tableId);
      return Right(table);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<TableEntity>>> getAvailableTables({int? page, int? limit}) async {
    try {
      final tables = await _remoteDataSource.getAvailableTables(page: page, limit: limit);
      return Right(tables);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }
}


