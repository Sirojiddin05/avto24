import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/features/common/data/models/error_model.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/list/data/models/charge_location_model.dart';
import 'package:i_watt_app/features/list/domain/entities/get_charge_locations_param_entity.dart';

abstract class MapRemoteDataSource {
  Future<List<ChargeLocationModel>> getLocationsList(GetChargeLocationParamEntity params);
  Future<List<ChargeLocationModel>> getCreatedLocations();
  Future<List<ChargeLocationModel>> getUpdatedLocations();
  Future<List<int>> getDeletedLocations();
  Future<String> getMapBoxApiKey();
  Future<bool> checkIfLocationDbUpdated(String lastUpdate);
}

class MapRemoteDataSourceImpl implements MapRemoteDataSource {
  final Dio _dio;
  const MapRemoteDataSourceImpl(this._dio);

  @override
  Future<List<ChargeLocationModel>> getLocationsList(GetChargeLocationParamEntity params) async {
    try {
      final before = DateTime.now();
      final response = await _dio.get(
        'chargers/MapLocationList/',
        queryParameters: params.toJson(),
      );
      final after = DateTime.now();
      print('fetch time: ${after.difference(before).inMilliseconds}');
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
  Future<List<ChargeLocationModel>> getCreatedLocations() async {
    final lastFetch = StorageRepository.getString(StorageKeys.createdLocationsLastFetch, defValue: '');
    try {
      final response = await _dio.get(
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
  Future<List<ChargeLocationModel>> getUpdatedLocations() async {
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
  Future<List<int>> getDeletedLocations() async {
    final lastFetch = StorageRepository.getString(StorageKeys.deletedLocationsLastFetch, defValue: '');
    try {
      final response = await _dio.get(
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
  Future<String> getMapBoxApiKey() async {
    try {
      final response = await _dio.get(
        'apitoken/mapbox/',
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return response.data['token'];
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
  Future<bool> checkIfLocationDbUpdated(String lastUpdate) async {
    try {
      final response = await _dio.get(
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
}
