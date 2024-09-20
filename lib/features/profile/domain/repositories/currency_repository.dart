import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/profile/domain/entities/currency_entity.dart';
import 'package:i_watt_app/features/profile/domain/entities/user_entity.dart';

abstract class CurrencyRepository {
  Future<Either<Failure, CurrencyEntity>> determineCurrency(
      {required double userLatitude, required double uerLongitude});
  Future<Either<Failure, GenericPagination<CurrencyEntity>>> getCurrencies({String next = ''});
  Future<Either<Failure, UserEntity>> setCurrency({required String currencyCode});
}
