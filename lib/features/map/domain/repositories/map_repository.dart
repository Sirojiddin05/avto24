import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_fuel_locations_from_local_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_locations_from_local_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_map_fuel_locations_params.dart';

abstract class MapRepository {
  Future<Either<Failure, bool>> checkIfLocationsDbUpdated(String lastUpdate);
  Future<Either<Failure, List<ChargeLocationEntity>>> getChargeLocationsFromRemote(GetLocationParamEntity params);
  Future<Either<Failure, List<ChargeLocationEntity>>> getChargeLocationsFromLocal(
      GetChargeLocationsFromLocalSourceParams params);
  Future<Either<Failure, List<ChargeLocationEntity>>> getCreatedChargeLocations();
  Future<Either<Failure, List<ChargeLocationEntity>>> getUpdatedChargeLocations();
  Future<Either<Failure, List<int>>> getDeletedChargeLocations();
  Future<Either<Failure, void>> saveChargeLocations(List<ChargeLocationEntity> locations);
  Future<Either<Failure, void>> deleteChargeLocations(List<int> locationIds);
  Future<Either<Failure, List<FuelLocationEntity>>> getFuelLocationsFromRemote(GetFuelLocationsParams params);
  Future<Either<Failure, List<FuelLocationEntity>>> getFuelLocationsFromLocal(GetFuelLocationsFromLocalParams params);
  Future<Either<Failure, void>> saveFuelLocations(List<FuelLocationEntity> locations);
}
