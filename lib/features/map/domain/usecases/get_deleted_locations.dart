import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class GetDeletedChargeLocationsUseCase implements UseCase<List<int>, NoParams> {
  final MapRepository repo;
  const GetDeletedChargeLocationsUseCase(this.repo);

  @override
  Future<Either<Failure, List<int>>> call(NoParams params) async {
    return await repo.getDeletedChargeLocations();
  }
}
