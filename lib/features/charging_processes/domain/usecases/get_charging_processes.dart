import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/in_progress_charing_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/repositories/charging_process_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';

class GetChargingProcessUseCase implements UseCase<GenericPagination<InProgressChargingEntity>, NoParams> {
  final ChargingProcessRepository repo;
  const GetChargingProcessUseCase(this.repo);

  @override
  Future<Either<Failure, GenericPagination<InProgressChargingEntity>>> call(NoParams params) async {
    return await repo.getChargingProcesses();
  }
}
