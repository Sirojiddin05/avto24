import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';

abstract class FacilitiesRepository {
  Future<Either<Failure, List<IdNameEntity>>> getFacilities();
}
