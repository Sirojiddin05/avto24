import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/payments_repository.dart';

class ConfirmCreditCardUseCase extends UseCase<void, ({String otp, String cardToken})> {
  final PaymentsRepository paymentsRepository;

  ConfirmCreditCardUseCase(this.paymentsRepository);

  @override
  Future<Either<Failure, void>> call(({String otp, String cardToken}) params) {
    return paymentsRepository.confirmCreditCard(otp: params.otp, cardToken: params.cardToken);
  }
}
