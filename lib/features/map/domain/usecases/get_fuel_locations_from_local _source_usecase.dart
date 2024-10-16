import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/get_fuel_locations_from_local_params.dart';
import 'package:i_watt_app/features/map/domain/repositories/map_repository.dart';

class GetFuelLocationsFromLocalSourceUseCase implements UseCase<List<FuelLocationEntity>, GetFuelLocationsFromLocalParams> {
  final MapRepository repo;
  const GetFuelLocationsFromLocalSourceUseCase(this.repo);

  @override
  Future<Either<Failure, List<FuelLocationEntity>>> call(GetFuelLocationsFromLocalParams params) async {
    return await repo.getFuelLocationsFromLocal(params);
  }
}
