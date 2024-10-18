import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:i_watt_app/features/list/domain/entities/location_entity.dart';

abstract class LocationsRepository {
  Future<Either<Failure, GenericPagination<LocationEntity>>> getLocations({required GetLocationParamEntity paramEntity});
  Future<Either<Failure, void>> saveUnSaveChargeLocation({required LocationEntity location});
  Stream<LocationEntity> saveUnSaveChargeLocationStream();
}
