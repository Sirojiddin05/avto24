import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/repositories/appeal_repository.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_repository.dart';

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
