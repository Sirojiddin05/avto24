import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/repositories/charge_locations_repository.dart';

class SaveUnSaveChargeLocationUseCase implements UseCase<void, LocationEntity> {
  final LocationsRepository repo;
  const SaveUnSaveChargeLocationUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(LocationEntity location) async {
    return await repo.saveUnSaveLocation(location: location);
  }
}
