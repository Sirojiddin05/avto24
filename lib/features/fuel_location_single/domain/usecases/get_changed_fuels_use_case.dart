import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/fuel_repository.dart';

class GetChangedFuelsUseCase implements UseCase<List<ChangedFuelDataEntity>, String> {
  final FuelLocationRepository repository;

  GetChangedFuelsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ChangedFuelDataEntity>>> call(params) async {
    return await repository.getChangedFuels(params);
  }
}
