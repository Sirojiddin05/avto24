import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_repository.dart';

class GetChangedFuelsUseCase implements UseCase<List<ChangedFuelDataEntity>, String> {
  final FuelLocationRepository repository;

  GetChangedFuelsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ChangedFuelDataEntity>>> call(params) async {
    return await repository.getChangedFuels(params);
  }
}
