import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/get_map_fuel_locations_params.dart';
import 'package:i_watt_app/features/map/domain/repositories/map_repository.dart';

class GetFuelLocationsUseCase implements UseCase<List<FuelLocationEntity>, GetFuelLocationsParams> {
  final MapRepository repo;
  const GetFuelLocationsUseCase(this.repo);

  @override
  Future<Either<Failure, List<FuelLocationEntity>>> call(GetFuelLocationsParams params) async {
    return await repo.getFuelLocationsFromRemote(params);
  }
}
