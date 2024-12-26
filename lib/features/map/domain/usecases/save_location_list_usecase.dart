import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class SaveChargeLocationListUseCase implements UseCase<void, List<ChargeLocationEntity>> {
  final MapRepository repo;
  const SaveChargeLocationListUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(List<ChargeLocationEntity> params) async {
    return await repo.saveChargeLocations(params);
  }
}
