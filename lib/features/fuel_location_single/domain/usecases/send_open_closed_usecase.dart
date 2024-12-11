import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/charge_location_single/domain/repositories/appeal_repository.dart';
import 'package:i_watt_app/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/fuel_repository.dart';

class SendOpenClosedUseCase implements UseCase<void, SendOpenClosedParams> {
  final FuelLocationSingleRepositoryImpl repo;

  const SendOpenClosedUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(SendOpenClosedParams params) async {
    return await repo.sendOpenClosedStatus(id: params.location, isOpen: params.isOpen);
  }
}

class SendOpenClosedParams {
  final int location;
  final bool isOpen;

  SendOpenClosedParams({
    required this.location,
    required this.isOpen,
  });
}
