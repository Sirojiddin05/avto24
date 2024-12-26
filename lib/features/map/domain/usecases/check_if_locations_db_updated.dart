import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class CheckIfLocationsDbUpdatedUseCase implements UseCase<void, String> {
  final MapRepository repo;
  const CheckIfLocationsDbUpdatedUseCase(this.repo);

  @override
  Future<Either<Failure, bool>> call(String params) async {
    return await repo.checkIfLocationsDbUpdated(params);
  }
}
