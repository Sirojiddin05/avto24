import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/fuel_repository.dart';

class GetFuelDetailUseCase
    implements UseCase<MapStationDetailEntity, FuelDetailParams> {
  final FuelRepository repository;

  GetFuelDetailUseCase({required this.repository});

  @override
  Future<Either<Failure, MapStationDetailEntity>> call(params) async {
    return await repository.getFuelSingle(id: params.id);
  }
}

class FuelDetailParams {
  final int id;

  FuelDetailParams({required this.id});
}
