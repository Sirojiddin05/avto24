import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class GetMapChargeLocationsUseCase implements UseCase<List<ChargeLocationEntity>, GetLocationParamEntity> {
  final MapRepository repo;
  const GetMapChargeLocationsUseCase(this.repo);

  @override
  Future<Either<Failure, List<ChargeLocationEntity>>> call(GetLocationParamEntity params) async {
    return await repo.getChargeLocationsFromRemote(params);
  }
}
