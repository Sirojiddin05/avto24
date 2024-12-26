import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/changed_fuel_data_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/map_station_detail_model.dart';

abstract class FuelDataSource {
  Future<MapStationDetailModel> getFuelSingle({required int id});

  Future<void> sendSave({required int id, required bool isSaved});

  Future<void> sendFuelPrice({
    required int id,
    required List<Map<String, dynamic>> fuels,
  });

  Future<void> sendOpenClosedStatus({
    required int id,
    required bool isOpen,
  });

  Future<List<ChangedFuelDataModel>> getChangedFuels(String id);
}

class FuelLocationSingleDataSourceImpl extends FuelDataSource {
  final Dio dio;

  FuelLocationSingleDataSourceImpl(this.dio);

  @override
  Future<MapStationDetailModel> getFuelSingle({required int id}) async {
    final Map<String, dynamic> params = {};
    final lat = StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final long = StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    if (lat != -1 && long != -1) {
      params['user_latitude'] = lat;
      params['user_longitude'] = long;
    }
    try {
      final response = await dio.get(
        'zapravka/MapStationDetail/$id/',
        queryParameters: params,
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return MapStationDetailModel.fromJson(response.data);
      } else {
        throw ServerException(statusCode: response.statusCode!, errorMessage: (response.data['errors'] as List).first['error'], error: '');
      }
    } on ServerException {
      rethrow;
    } on DioException {
      rethrow;
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> sendSave({required int id, required bool isSaved}) async {
    try {
      final response = await dio.put(
        'common/FavouriteStation/$id/',
        data: {"is_saved": isSaved},
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return;
      }
    } on ServerException {
      rethrow;
    } on DioException {
      rethrow;
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> sendFuelPrice({
    required int id,
    required List<Map<String, dynamic>> fuels,
  }) async {
    try {
      final response = await dio.put(
        'zapravka/StationReport/$id/',
        data: {"fuels": fuels},
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return;
      }
    } on ServerException {
      rethrow;
    } on DioException {
      rethrow;
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<List<ChangedFuelDataModel>> getChangedFuels(String id) async {
    final key = "${StorageKeys.changedFuelTypes}$id";
    final hasKey = StorageRepository.containsKey(key);
    if (!hasKey) {
      return <ChangedFuelDataModel>[];
    }
    final result = json.decode(StorageRepository.getString(key));
    final date = DateTime.fromMillisecondsSinceEpoch(result['date']);
    final differenceInHours = DateTime.now().difference(date).inHours;
    if (differenceInHours > 12) {
      await StorageRepository.deleteString(key);
      return [];
    }
    final List<ChangedFuelDataModel> list = [];
    for (var i in result['changed_fuels']) {
      list.add(ChangedFuelDataModel.fromJson(i));
    }
    return list;
  }

  @override
  Future<void> sendOpenClosedStatus({required int id, required bool isOpen}) async {
    final Map<String,dynamic> data = {};
    data.putIfAbsent('open', () => isOpen);
    final userLat = StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final userLong = StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    if (userLat != -1 && userLong != -1) {
      data.putIfAbsent('user_latitude', () => userLat);
      data.putIfAbsent('user_longitude', () => userLong);
    }
    try {
      final response = await dio.patch(
        'zapravka/StationReport/$id/',
        data: data,
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return;
      }else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: response.statusCode ?? 0,
          errorMessage: error.message,
          error: error.error,
        );
      }
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }
}
