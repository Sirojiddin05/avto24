import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class SaveFuelLocationListUseCase implements UseCase<void, List<FuelLocationEntity>> {
  final MapRepository repo;
  const SaveFuelLocationListUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(List<FuelLocationEntity> params) async {
    return await repo.saveFuelLocations(params);
  }
}
