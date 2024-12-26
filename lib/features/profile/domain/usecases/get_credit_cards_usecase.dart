import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/credit_card_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/payments_repository.dart';

class GetCreditCardsUseCase extends UseCase<GenericPagination<CreditCardEntity>, String?> {
  final PaymentsRepository paymentsRepository;

  GetCreditCardsUseCase(this.paymentsRepository);

  @override
  Future<Either<Failure, GenericPagination<CreditCardEntity>>> call(String? params) {
    return paymentsRepository.getCreditCards(next: params);
  }
}
