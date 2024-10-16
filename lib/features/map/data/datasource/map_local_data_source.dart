import 'dart:async';

import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/core/util/db_helpers/charge_locations_db_helper.dart';
import 'package:i_watt_app/features/list/data/models/charge_location_model.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/map/data/models/fuel_location_model.dart';
import 'package:i_watt_app/features/map/domain/entities/get_locations_from_local_params.dart';

abstract class MapLocalDataSource {
  Future<List<ChargeLocationModel>> getMapChargeLocations(GetFromLocationsFromLocalSourceParams params);
  Future<List<FuelLocationModel>> getMapFuelLocations();
  Future<void> saveLocationList(List<ChargeLocationEntity> locations);
  Future<void> deleteLocations({required List<int> locationIds});
}

class MapLocalDataSourceImpl implements MapLocalDataSource {
  final ChargeLocationsDbHelper dbHelper;
  const MapLocalDataSourceImpl(this.dbHelper);
  @override
  Future<List<ChargeLocationModel>> getMapChargeLocations(GetFromLocationsFromLocalSourceParams params) async {
    try {
      final query = params.generateQuery();
      final where = query.conditions;
      final args = query.args;
      final result = await dbHelper.fetchLocations(
        where: where,
        whereArgs: args,
      );
      return List<ChargeLocationModel>.generate(result.length, (index) => ChargeLocationModel.fromJson(result[index]));
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> saveLocationList(List<ChargeLocationEntity> locations) async {
    try {
      await dbHelper.saveLocationsList(locations);
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> deleteLocations({required List<int> locationIds}) async {
    try {
      dbHelper.deleteItems(locationIds);
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  @override
  Future<List<FuelLocationModel>> getMapFuelLocations() async {
    return <FuelLocationModel>[];
  }
}
