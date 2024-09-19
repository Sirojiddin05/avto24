import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/profile/domain/entities/currency_entity.dart';
import 'package:i_watt_app/features/profile/domain/repositories/currency_repository.dart';

class GetCurrenciesUseCase extends UseCase<GenericPagination<CurrencyEntity>, String> {
  final CurrencyRepository repository;

  GetCurrenciesUseCase(this.repository);

  @override
  Future<Either<Failure, GenericPagination<CurrencyEntity>>> call(String params) async {
    return await repository.getCurrencies(next: params);
  }
}
