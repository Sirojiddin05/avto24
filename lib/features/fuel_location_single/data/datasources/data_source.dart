import 'package:dio/dio.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/map_station_detail_model.dart';

abstract class FuelDataSource {
  Future<MapStationDetailModel> getFuelSingle({required int id});

  Future<void> sendSave({required int id, required bool isSaved});
}

class FuelDataSourceImpl extends FuelDataSource {
  final Dio dio;

  FuelDataSourceImpl(this.dio);

  @override
  Future<MapStationDetailModel> getFuelSingle({required int id}) async {
    try {
      final response = await dio.get(
        'zapravka/MapStationDetail/$id/',
      );
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return MapStationDetailModel.fromJson(response.data);
      } else {
        throw ServerException(
            statusCode: response.statusCode!,
            errorMessage: (response.data['errors'] as List).first['error'],
            error: '');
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
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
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
}
