import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_repository.dart';

class GetFuelDetailUseCase implements UseCase<FuelLocationSingleEntity, int> {
  final FuelLocationRepository repository;

  GetFuelDetailUseCase(this.repository);

  @override
  Future<Either<Failure, FuelLocationSingleEntity>> call(params) async {
    return await repository.getFuelSingle(id: params);
  }
}
