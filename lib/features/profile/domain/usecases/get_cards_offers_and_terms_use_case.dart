import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/profile/domain/entities/static_page_entity.dart';
import 'package:i_watt_app/features/profile/domain/repositories/payments_repository.dart';

class GetCardsOffersAndTermsUseCase implements UseCase<StaticPageEntity, NoParams> {
  final PaymentsRepository repository;
  GetCardsOffersAndTermsUseCase(this.repository);

  @override
  Future<Either<Failure, StaticPageEntity>> call(NoParams params) async => await repository.getCardsOffersAndTerms();
}
