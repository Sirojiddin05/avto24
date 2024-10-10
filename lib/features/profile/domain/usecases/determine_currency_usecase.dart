import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/profile/domain/entities/currency_entity.dart';
import 'package:i_watt_app/features/profile/domain/repositories/currency_repository.dart';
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
