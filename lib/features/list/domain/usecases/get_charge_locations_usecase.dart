import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/repositories/charge_locations_repository.dart';

class GetChargeLocationsUseCase implements UseCase<GenericPagination<LocationEntity>, GetLocationParamEntity> {
  final LocationsRepository repo;
  const GetChargeLocationsUseCase(this.repo);

  @override
  Future<Either<Failure, GenericPagination<LocationEntity>>> call(GetLocationParamEntity params) async {
    return await repo.getLocations(paramEntity: params);
  }
}
