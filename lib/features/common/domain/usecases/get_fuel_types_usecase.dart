import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';
import 'package:i_watt_app/features/common/domain/repositories/fuel_types_repository.dart';

class GetFuelTypesUseCase implements UseCase<GenericPagination<IdNameEntity>, String> {
  final FuelTypesRepository repository;
  GetFuelTypesUseCase(this.repository);
  @override
  Future<Either<Failure, GenericPagination<IdNameEntity>>> call(String params) async {
    return repository.getFuelTypes(next: params);
  }
}
