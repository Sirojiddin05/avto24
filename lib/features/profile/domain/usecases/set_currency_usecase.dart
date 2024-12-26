import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/user_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/currency_repository.dart';

class SetCurrencyUseCase extends UseCase<UserEntity, String> {
  final CurrencyRepository repository;

  SetCurrencyUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(String params) async {
    return await repository.setCurrency(currencyCode: params);
  }
}
