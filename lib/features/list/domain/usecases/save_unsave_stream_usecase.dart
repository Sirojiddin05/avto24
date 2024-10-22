import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/features/list/domain/entities/location_entity.dart';
import 'package:i_watt_app/features/list/domain/repositories/charge_locations_repository.dart';

class SaveUnSaveStreamUseCase implements StreamUseCase<LocationEntity, NoParams> {
  final LocationsRepository repository;
  SaveUnSaveStreamUseCase(this.repository);
  @override
  Stream<LocationEntity> call(NoParams params) async* {
    yield* repository.saveUnSaveChargeLocationStream();
  }
}
