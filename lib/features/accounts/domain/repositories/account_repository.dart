import 'package:dartz/dartz.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/accounts/domain/entities/account.dart';


abstract class AccountRespository {
  /// Fetches a paginated list of accounts
  Future<Either<NetworkExceptions, List<Account>>> getAccounts({
    required int pageId,
    required int pageSize,
  });
  
}
