import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/invoice/domain/entities/invoice.dart';
import 'package:kebar_restaurant/features/invoice/domain/repositories/invoice_repository.dart';
import 'package:kebar_restaurant/features/invoice/infrastructure/datasources/invoice_remote_data_source.dart';

@Injectable(as: InvoiceRepository)
class InvoiceRepositoryImpl implements InvoiceRepository {
  InvoiceRepositoryImpl(this._remote);

  final InvoiceRemoteDataSource _remote;

  @override
  Future<Either<NetworkExceptions, ApiInvoicesResponse>> getUserInvoices({int? page, int? limit}) async {
    try {
      final response = await _remote.getUserInvoices(page: page ?? 1, limit: limit ?? 10);
      return Right(response);
    } catch (e) {
      return Left(NetworkExceptions.getDioException(e));
    }
  }
}


