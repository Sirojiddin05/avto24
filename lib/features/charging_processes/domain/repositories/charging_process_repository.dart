import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/in_progress_charing_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/start_process_param_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/start_process_response_entity.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';

abstract class ChargingProcessRepository {
  Future<Either<Failure, CommandResultResponseEntity>> startChargingProcess({required StartProcessParamEntity params});
  Future<Either<Failure, CommandResultResponseEntity>> stopChargingProcess({required int transaction});
  Future<Either<Failure, GenericPagination<InProgressChargingEntity>>> getChargingProcesses();
}
