import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/currency_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/currency_repository.dart';

class GetCurrenciesUseCase extends UseCase<GenericPagination<CurrencyEntity>, String> {
  final CurrencyRepository repository;

  GetCurrenciesUseCase(this.repository);

  @override
  Future<Either<Failure, GenericPagination<CurrencyEntity>>> call(String params) async {
    return await repository.getCurrencies(next: params);
  }
}
