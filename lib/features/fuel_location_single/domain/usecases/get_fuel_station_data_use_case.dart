import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_payment_repository.dart';

class GetFuelStationDataUseCase extends UseCase<GenericPagination<StationColumnEntity>, int> {
  final FuelPaymentRepository repository;

  GetFuelStationDataUseCase(this.repository);

  @override
  Future<Either<Failure, GenericPagination<StationColumnEntity>>> call(int params) async =>
      repository.getFuelStationData(params);
}
