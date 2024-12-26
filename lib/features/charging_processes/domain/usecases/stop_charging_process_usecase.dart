import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/start_process_response_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/repositories/charging_process_repository.dart';

class StopChargingProcessUseCase implements UseCase<CommandResultResponseEntity, int> {
  final ChargingProcessRepository repo;
  const StopChargingProcessUseCase(this.repo);

  @override
  Future<Either<Failure, CommandResultResponseEntity>> call(int params) async {
    return await repo.stopChargingProcess(transaction: params);
  }
}
