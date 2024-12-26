import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_locations_from_local_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/repositories/map_repository.dart';

class GetChargeLocationsFromLocalSourceUseCase
    implements UseCase<List<ChargeLocationEntity>, GetChargeLocationsFromLocalSourceParams> {
  final MapRepository repo;
  const GetChargeLocationsFromLocalSourceUseCase(this.repo);

  @override
  Future<Either<Failure, List<ChargeLocationEntity>>> call(GetChargeLocationsFromLocalSourceParams params) async {
    return await repo.getChargeLocationsFromLocal(params);
  }
}
