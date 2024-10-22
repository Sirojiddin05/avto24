import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';
import 'package:i_watt_app/features/map/domain/repositories/map_repository.dart';

class SaveFuelLocationListUseCase implements UseCase<void, List<FuelLocationEntity>> {
  final MapRepository repo;
  const SaveFuelLocationListUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(List<FuelLocationEntity> params) async {
    return await repo.saveFuelLocations(params);
  }
}
