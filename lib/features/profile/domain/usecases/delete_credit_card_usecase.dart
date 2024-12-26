import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/payments_repository.dart';

class DeleteCreditCardUseCase extends UseCase<void, int> {
  final PaymentsRepository paymentsRepository;

  DeleteCreditCardUseCase(this.paymentsRepository);

  @override
  Future<Either<Failure, void>> call(int params) {
    return paymentsRepository.deleteCreditCard(userCardId: params);
  }
}
