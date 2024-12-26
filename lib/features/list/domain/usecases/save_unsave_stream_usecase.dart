import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/repositories/charge_locations_repository.dart';

class SaveUnSaveStreamUseCase implements StreamUseCase<LocationEntity, NoParams> {
  final LocationsRepository repository;
  SaveUnSaveStreamUseCase(this.repository);
  @override
  Stream<LocationEntity> call(NoParams params) async* {
    yield* repository.saveUnSaveChargeLocationStream();
  }
}
