import 'dart:async';

import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/charge_locations_db_helper.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/fuel_locations_db_helper.dart';
import 'package:avto_24_navigator_package/features/list/data/models/charge_location_model.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/data/models/fuel_location_model.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_fuel_locations_from_local_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_locations_from_local_params.dart';

abstract class MapLocalDataSource {
  Future<List<ChargeLocationModel>> getMapChargeLocations(GetChargeLocationsFromLocalSourceParams params);
  Future<List<FuelLocationModel>> getMapFuelLocations(GetFuelLocationsFromLocalParams params);
  Future<void> saveChargeLocationList(List<ChargeLocationEntity> locations);
  Future<void> saveFuelLocationList(List<FuelLocationEntity> locations);
  Future<void> deleteChargeLocations({required List<int> locationIds});
}

class MapLocalDataSourceImpl implements MapLocalDataSource {
  final ChargeLocationsDbHelper chargeDbHelper;
  final FuelLocationsDbHelper fuelDbHelper;
  const MapLocalDataSourceImpl(this.chargeDbHelper, this.fuelDbHelper);
  @override
  Future<List<ChargeLocationModel>> getMapChargeLocations(GetChargeLocationsFromLocalSourceParams params) async {
    try {
      final query = params.generateQuery();
      final where = query.conditions;
      final args = query.args;
      final result = await chargeDbHelper.fetchLocations(
        where: where,
        whereArgs: args,
      );
      return List<ChargeLocationModel>.generate(result.length, (index) => ChargeLocationModel.fromJson(result[index]));
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> saveChargeLocationList(List<ChargeLocationEntity> locations) async {
    try {
      await chargeDbHelper.saveLocationsList(locations);
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> deleteChargeLocations({required List<int> locationIds}) async {
    try {
      chargeDbHelper.deleteItems(locationIds);
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  @override
  Future<List<FuelLocationModel>> getMapFuelLocations(GetFuelLocationsFromLocalParams params) async {
    try {
      final query = params.generateQuery();
      final where = query.conditions;
      final args = query.args;
      final result = await fuelDbHelper.fetchLocations(
        where: where,
        whereArgs: args,
      );
      return List<FuelLocationModel>.generate(result.length, (index) {
        return FuelLocationModel.fromJson(result[index]);
      });
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> saveFuelLocationList(List<FuelLocationEntity> locations) async {
    try {
      await fuelDbHelper.saveLocationsList(locations);
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }
}
