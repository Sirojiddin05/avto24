import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/list/data/models/location_model.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';

abstract class LocationsDataSource {
  Future<GenericPagination<LocationModel>> getLocations({required GetLocationParamEntity paramEntity});
  Future<void> saveUnSaveChargeLocation({required int id, required bool isFavorite});
}

class LocationsDataSourceImpl implements LocationsDataSource {
  final Dio _dio;

  const LocationsDataSourceImpl(this._dio);

  @override
  Future<GenericPagination<LocationModel>> getLocations({required GetLocationParamEntity paramEntity}) async {
    late final String baseUrl;
    if (paramEntity.next.isNotEmpty) {
      baseUrl = paramEntity.next;
    } else {
      baseUrl = 'common/StationList/';
    }
    try {
      final response = await _dio.get(
        baseUrl,
        queryParameters: baseUrl != paramEntity.next ? paramEntity.toJson() : null,
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return GenericPagination.fromJson(
          response.data,
          (p0) {
            return LocationModel.fromJson(p0 as Map<String, dynamic>);
          },
        );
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
  Future<void> saveUnSaveChargeLocation({required int id, required bool isFavorite}) async {
    try {
      final response = await _dio.put(
        'common/FavouriteStation/$id/',
        data: {"is_saved": isFavorite},
      );
      if (!(response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300)) {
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
