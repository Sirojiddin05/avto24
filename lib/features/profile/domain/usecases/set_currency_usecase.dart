import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/profile/domain/entities/user_entity.dart';
import 'package:i_watt_app/features/profile/domain/repositories/currency_repository.dart';

class SetCurrencyUseCase extends UseCase<UserEntity, String> {
  final CurrencyRepository repository;

  SetCurrencyUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(String params) async {
    return await repository.setCurrency(currencyCode: params);
  }
}
