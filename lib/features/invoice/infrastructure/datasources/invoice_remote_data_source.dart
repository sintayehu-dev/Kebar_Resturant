import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/invoice/domain/entities/invoice.dart';

/// Remote data source for invoices
abstract class InvoiceRemoteDataSource {
  /// GET /user-invoices?page=&limit=
  Future<ApiInvoicesResponse> getUserInvoices({required int page, required int limit});

  // Other endpoints removed to match current domain contract
}

@Injectable(as: InvoiceRemoteDataSource)
class InvoiceRemoteDataSourceImpl implements InvoiceRemoteDataSource {
  @override
  Future<ApiInvoicesResponse> getUserInvoices({required int page, required int limit}) async {
    try {
      final client = getIt<HttpService>().client(requireAuth: true);
      final Response response = await client.get(
        '/user-invoices',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );

      if (response.data is Map<String, dynamic>) {
        return ApiInvoicesResponse.fromJson(response.data as Map<String, dynamic>);
      }

      // If backend returns a bare list, adapt to expected shape
      if (response.data is List) {
        final list = (response.data as List)
            .map((e) => ApiInvoice.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();

        // fabricate minimal pagination since none provided
        final pagination = ApiInvoicesPagination(
          page: page,
          limit: limit,
          total: list.length,
          totalPages: (list.length / limit).ceil(),
          hasNext: false,
          hasPrev: page > 1,
          nextPage: null,
          prevPage: page > 1 ? page - 1 : null,
        );
        return ApiInvoicesResponse(data: list, pagination: pagination);
      }

      // Fallback empty
      return ApiInvoicesResponse(
        data: const [],
        pagination: ApiInvoicesPagination(
          page: page,
          limit: limit,
          total: 0,
          totalPages: 0,
          hasNext: false,
          hasPrev: false,
          nextPage: null,
          prevPage: null,
        ),
      );
    } on DioException {
      rethrow;
    }
  }

}


