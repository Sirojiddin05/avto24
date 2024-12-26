import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/charge_location_single_entity.dart';

abstract class ChargeLocationSingleRepository {
  Future<Either<Failure, ChargeLocationSingleEntity>> getLocationSingle(int id);
}
