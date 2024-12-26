import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/static_page_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/payments_repository.dart';

class GetCardsOffersAndTermsUseCase implements UseCase<StaticPageEntity, NoParams> {
  final PaymentsRepository repository;
  GetCardsOffersAndTermsUseCase(this.repository);

  @override
  Future<Either<Failure, StaticPageEntity>> call(NoParams params) async => await repository.getCardsOffersAndTerms();
}
