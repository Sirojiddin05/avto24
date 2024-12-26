import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/currency_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/currency_repository.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

class DetermineCurrencyUseCase extends UseCase<CurrencyEntity, LatLng> {
  final CurrencyRepository repository;

  DetermineCurrencyUseCase(this.repository);

  @override
  Future<Either<Failure, CurrencyEntity>> call(LatLng params) async {
    return await repository.determineCurrency(
      userLatitude: params.latitude,
      uerLongitude: params.longitude,
    );
  }
}
