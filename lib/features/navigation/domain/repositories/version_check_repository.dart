import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_features_entity.dart';

abstract class VersionCheckRepository {
  Future<Either<Failure, VersionEntity>> getAppLatestVersion();

  Future<Either<Failure, GenericPagination<SliderDataEntity>>> getVersionFeatures(int versionId);
}
