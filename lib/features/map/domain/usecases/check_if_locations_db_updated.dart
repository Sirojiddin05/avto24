import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/map/domain/repositories/map_repository.dart';

class CheckIfLocationsDbUpdatedUseCase implements UseCase<void, String> {
  final MapRepository repo;
  const CheckIfLocationsDbUpdatedUseCase(this.repo);

  @override
  Future<Either<Failure, bool>> call(String params) async {
    return await repo.checkIdLocationsDbUpdated(params);
  }
}
