import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/payments_repository.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/pay_with_card_params.dart';

class PayWithCardUseCase extends UseCase<void, PayWithCardParams> {
  final PaymentsRepository paymentsRepository;

  PayWithCardUseCase(this.paymentsRepository);

  @override
  Future<Either<Failure, void>> call(PayWithCardParams params) {
    return paymentsRepository.payWithCard(cardId: params.cardId, amount: params.amount);
  }
}
