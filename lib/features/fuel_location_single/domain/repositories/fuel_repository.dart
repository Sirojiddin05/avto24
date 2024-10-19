import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/add_review_success_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/static_page_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/upload_file_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/usecases/add_new_review_usecase.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/usecases/get_review_list_usecase.dart';

abstract class FuelRepository {
  Future<Either<Failure, MapStationDetailEntity>> getFuelSingle(
      {required int id, required double long, required double lat});

  Future<Either<Failure, void>> sendSave({
    required int id,
    required bool isSaved,
  });

  Future<Either<Failure, void>> sendFuelPrice(
      {required int id, required List<Map<String, dynamic>> fuels});
}
