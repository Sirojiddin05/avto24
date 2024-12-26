import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_features_entity.dart';

abstract class InstructionsRepository {
  Future<Either<Failure, GenericPagination<SliderDataEntity>>> getInstructions(String type);
}
