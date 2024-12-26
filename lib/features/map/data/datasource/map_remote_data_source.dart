import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/list/data/models/charge_location_model.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/map/data/models/fuel_location_model.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_map_fuel_locations_params.dart';

abstract class MapRemoteDataSource {
  Future<List<ChargeLocationModel>> getChargeLocationsList(GetLocationParamEntity params);
  Future<List<ChargeLocationModel>> getCreatedChargeLocations();
  Future<List<ChargeLocationModel>> getUpdatedChargeLocations();
  Future<List<int>> getDeletedChargeLocations();
  Future<bool> checkIfChargeLocationDbUpdated(String lastUpdate);
  Future<List<FuelLocationModel>> getFuelLocationsList(GetFuelLocationsParams params);
}

class MapRemoteDataSourceImpl implements MapRemoteDataSource {
  final Dio _dio;
  final Dio _iWattDio;
  const MapRemoteDataSourceImpl(this._dio, this._iWattDio);

  @override
  Future<List<ChargeLocationModel>> getChargeLocationsList(GetLocationParamEntity params) async {
    const path = 'chargers/MapLocationList/';
    final queryParams = params.paramsAsString();
    final requestPath = queryParams.isEmpty ? path : '$path?$queryParams';
    try {
      final response = await _iWattDio.get(
        requestPath,
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        try {
          final fetchTime = DateFormat('yyyy-MM-ddThh:mm:ss').format(DateTime.now().toLocal());
          await StorageRepository.putString(StorageKeys.locationsLastFetch, fetchTime);
          final data = GenericPagination<ChargeLocationModel>.fromJson(
              {'results': response.data}, (p0) => ChargeLocationModel.fromJson(p0 as Map<String, dynamic>)).results;
          return data;
        } catch (e) {
          throw ParsingException(errorMessage: e.toString());
        }
      } else {
        if (response.data is Map<String, dynamic>) {
          final error = GenericErrorModel.fromJson(response.data);
          throw ServerException(
            statusCode: error.statusCode,
            errorMessage: error.message,
            error: error.error,
          );
        } else {
          throw ServerException(error: response.data, errorMessage: response.data);
        }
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

  @override
  Future<List<ChargeLocationModel>> getCreatedChargeLocations() async {
    final lastFetch = StorageRepository.getString(StorageKeys.createdLocationsLastFetch, defValue: '');
    try {
      final response = await _iWattDio.get(
        'chargers/MobileDbSync/create/',
        queryParameters: {'created_at__gte': lastFetch},
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        await StorageRepository.putString(
            StorageKeys.createdLocationsLastFetch, DateTime.now().toLocal().toIso8601String());
        final data = GenericPagination<ChargeLocationModel>.fromJson(
            {'results': response.data}, (p0) => ChargeLocationModel.fromJson(p0 as Map<String, dynamic>)).results;
        return data;
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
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

  @override
  Future<List<ChargeLocationModel>> getUpdatedChargeLocations() async {
    final lastFetch = StorageRepository.getString(StorageKeys.updatedLocationsLastFetch, defValue: '');
    try {
      final response = await _dio.get(
        'chargers/MobileDbSync/update/',
        queryParameters: {'created_at__gte': lastFetch},
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        await StorageRepository.putString(
            StorageKeys.updatedLocationsLastFetch, DateTime.now().toLocal().toIso8601String());
        final data = GenericPagination<ChargeLocationModel>.fromJson(
            {'results': response.data}, (p0) => ChargeLocationModel.fromJson(p0 as Map<String, dynamic>)).results;
        return data;
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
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

  @override
  Future<List<int>> getDeletedChargeLocations() async {
    final lastFetch = StorageRepository.getString(StorageKeys.deletedLocationsLastFetch, defValue: '');
    try {
      final response = await _iWattDio.get(
        'chargers/MobileDbSync/delete/',
        queryParameters: {'created_at__gte': lastFetch},
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        await StorageRepository.putString(
            StorageKeys.deletedLocationsLastFetch, DateTime.now().toLocal().toIso8601String());
        final data = List.generate((response.data as List).length, (index) => response.data[index] as int);
        return data;
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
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

  @override
  Future<bool> checkIfChargeLocationDbUpdated(String lastUpdate) async {
    try {
      final response = await _iWattDio.get(
        'chargers/MobileDBFullUpdate/?last_update=$lastUpdate',
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return response.data['refresh_db'];
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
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

  @override
  Future<List<FuelLocationModel>> getFuelLocationsList(GetFuelLocationsParams params) async {
    const path = 'zapravka/MapStationList/';
    final queryParams = params.paramsAsString();
    final requestPath = queryParams.isEmpty ? path : '$path?$queryParams';
    try {
      final response = await _dio.get(
        requestPath,
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        final data = GenericPagination<FuelLocationModel>.fromJson({'results': response.data}, (p0) {
          return FuelLocationModel.fromJson(p0 as Map<String, dynamic>);
        }).results;
        return data;
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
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
