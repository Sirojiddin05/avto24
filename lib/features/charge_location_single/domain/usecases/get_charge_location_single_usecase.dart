import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/charge_location_single_entity.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/repositories/charge_location_single_repository.dart';

class GetChargeLocationSingleUseCase implements UseCase<ChargeLocationSingleEntity, int> {
  final ChargeLocationSingleRepository repo;
  const GetChargeLocationSingleUseCase(this.repo);

  @override
  Future<Either<Failure, ChargeLocationSingleEntity>> call(int params) {
    return repo.getLocationSingle(params);
  }
}
