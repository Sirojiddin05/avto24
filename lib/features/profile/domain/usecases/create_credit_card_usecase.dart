import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/create_card_params.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/create_credit_card_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/payments_repository.dart';

class CreateCreditCardUseCase extends UseCase<CreateCreditCardEntity, CreateCardParams> {
  final PaymentsRepository paymentsRepository;

  CreateCreditCardUseCase(this.paymentsRepository);

  @override
  Future<Either<Failure, CreateCreditCardEntity>> call(CreateCardParams params) {
    return paymentsRepository.createCreditCard(cardNumber: params.cardNumber, expireDate: params.expireDate);
  }
}
