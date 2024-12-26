import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';

abstract class FuelLocationRepository {
  Future<Either<Failure, FuelLocationSingleEntity>> getFuelSingle({required int id});

  Future<Either<Failure, void>> sendSave({
    required int id,
    required bool isSaved,
  });

  Future<Either<Failure, void>> sendFuelPrice({required int id, required List<Map<String, dynamic>> fuels});

  Future<Either<Failure, void>> sendOpenClosedStatus({required int id, required bool isOpen});

  Future<Either<Failure, List<ChangedFuelDataEntity>>> getChangedFuels(String id);
}
