// import 'package:i_watt_app/core/error/failure_handler.dart';
// import 'package:i_watt_app/core/usecases/base_usecase.dart';
// import 'package:i_watt_app/core/util/either.dart';
// import 'package:i_watt_app/features/profile/domain/entities/currency_entity.dart';
// import 'package:i_watt_app/features/profile/domain/repositories/currency_repository.dart';
// import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
//
// class DetermineCurrencyUseCase extends UseCase<CurrencyEntity, Position> {
//   final CurrencyRepository repository;
//
//   DetermineCurrencyUseCase(this.repository);
//
//   @override
//   Future<Either<Failure, CurrencyEntity>> call(Position params) async {
//     return await repository.determineCurrency(
//       userLatitude: params.lat.toDouble(),
//       uerLongitude: params.lng.toDouble(),
//     );
//   }
// }
