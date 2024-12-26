import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/repositories/version_check_repository.dart';

class GetAppLatestVersionUseCase implements UseCase<VersionEntity, NoParams> {
  final VersionCheckRepository repo;

  const GetAppLatestVersionUseCase(this.repo);

  @override
  Future<Either<Failure, VersionEntity>> call(NoParams params) async {
    return await repo.getAppLatestVersion();
  }
}
