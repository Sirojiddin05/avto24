import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/currency_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/user_entity.dart';

abstract class CurrencyRepository {
  Future<Either<Failure, CurrencyEntity>> determineCurrency(
      {required double userLatitude, required double uerLongitude});
  Future<Either<Failure, GenericPagination<CurrencyEntity>>> getCurrencies({String next = ''});
  Future<Either<Failure, UserEntity>> setCurrency({required String currencyCode});
}
