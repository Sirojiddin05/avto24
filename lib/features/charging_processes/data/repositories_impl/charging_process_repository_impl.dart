import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/in_progress_charing_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/datasource/charging_process_datasource.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/start_process_param_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/start_process_response_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/repositories/charging_process_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';

class ChargingProcessRepositoryImpl extends ChargingProcessRepository {
  final ChargingProcessDataSource dataSource;

  ChargingProcessRepositoryImpl(this.dataSource);
  @override
  Future<Either<Failure, CommandResultResponseEntity>> startChargingProcess(
      {required StartProcessParamEntity params}) async {
    try {
      final result = await dataSource.startChargingProcess(params: params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, CommandResultResponseEntity>> stopChargingProcess({required int transaction}) async {
    try {
      final result = await dataSource.stopChargingProcess(transactionId: transaction);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, GenericPagination<InProgressChargingEntity>>> getChargingProcesses() async {
    try {
      final result = await dataSource.getChargingProcesses();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }
}
