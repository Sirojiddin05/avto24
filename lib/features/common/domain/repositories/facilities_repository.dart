import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';

abstract class FacilitiesRepository {
  Future<Either<Failure, List<IdNameEntity>>> getFacilities();
}
