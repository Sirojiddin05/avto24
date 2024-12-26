import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/models/charge_location_single_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';

abstract class ChargeLocationSingleDataSource {
  Future<ChargeLocationSingleModel> getLocationSingle(int id);
}

class ChargeLocationSingleDataSourceImpl implements ChargeLocationSingleDataSource {
  final Dio _iWattDio;
  final Dio _dio;

  const ChargeLocationSingleDataSourceImpl(this._iWattDio, this._dio);
  @override
  Future<ChargeLocationSingleModel> getLocationSingle(int id) async {
    final Map<String, dynamic> params = {};
    final lat = StorageRepository.getDouble(StorageKeys.latitude, defValue: 41.311081);
    final long = StorageRepository.getDouble(StorageKeys.longitude, defValue: 69.240562);
    if (lat != -1 && long != -1) {
      params['user_latitude'] = lat;
      params['user_longitude'] = long;
    }
    try {
      final response = await _iWattDio.get(
        'https://xn--ls8h.i-watt.uz/api/v2/chargers/LocationDetail/$id/',
        queryParameters: params,
      );
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        final data = response.data as Map<String, dynamic>;
        final isSaved = await _dio.get('common/StationDetail/iwattLocation/${data['id']}/');
        data['is_favorite'] = isSaved.data['is_favorite'];
        data.putIfAbsent('common_station_id', () => isSaved.data['id']);
        return ChargeLocationSingleModel.fromJson(data);
      } else {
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
