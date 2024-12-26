import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_features_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/repositories/version_check_repository.dart';

class GetVersionFeaturesUseCase implements UseCase<GenericPagination<SliderDataEntity>, int> {
  final VersionCheckRepository repo;

  const GetVersionFeaturesUseCase(this.repo);

  @override
  Future<Either<Failure, GenericPagination<SliderDataEntity>>> call(int params) async {
    return await repo.getVersionFeatures(params);
  }
}
