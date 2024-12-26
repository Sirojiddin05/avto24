import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/location_filter_key_entity.dart';

abstract class LocationFilterKeyRepository {
  Future<Either<Failure, List<LocationFilterKeyEntity>>> getLocationFilterKeys();
}
