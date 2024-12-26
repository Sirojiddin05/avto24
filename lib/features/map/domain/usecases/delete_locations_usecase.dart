import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class DeleteChargeLocationsUseCase implements UseCase<void, List<int>> {
  final MapRepository repo;
  const DeleteChargeLocationsUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(List<int> params) async {
    return await repo.deleteChargeLocations(params);
  }
}
