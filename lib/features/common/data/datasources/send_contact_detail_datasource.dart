import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/map_station_detail_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';

abstract class SendContactDetailDataSource {
  Future<void> sendContactDetail({required int stationId, required String action, required String contactType});
}

class SendContactSourceImpl extends SendContactDetailDataSource {
  final Dio dio;

  SendContactSourceImpl(this.dio);

  @override
  Future<void> sendContactDetail({required int stationId, required String action, required String contactType}) async {
    try {
      final response = await dio.post(
        'common/UserStationContactCreate/',
        data: {
          "station": stationId,
          "action": action,
          "contact": contactType,
        },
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
}
