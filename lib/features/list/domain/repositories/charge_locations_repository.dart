import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';

abstract class LocationsRepository {
  Future<Either<Failure, GenericPagination<LocationEntity>>> getLocations({required GetLocationParamEntity paramEntity});
  Future<Either<Failure, void>> saveUnSaveLocation({required LocationEntity location});
  Stream<LocationEntity> saveUnSaveChargeLocationStream();
}
