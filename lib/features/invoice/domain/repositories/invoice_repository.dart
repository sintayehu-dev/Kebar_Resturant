import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/invoice/domain/entities/invoice.dart';

/// Repository contract for Invoices domain
abstract class InvoiceRepository {
  /// Get user's invoices with pagination
  /// Maps to: GET /user-invoices?page=1&limit=10
  /// Returns paginated list of user invoices
  Future<Either<NetworkExceptions, ApiInvoicesResponse>> getUserInvoices({
    int? page,
    int? limit,
  });
}
