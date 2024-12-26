import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/datasources/appeal_datasource.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/repositories/appeal_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';

class ChargeLocationAppealRepositoryImpl extends AppealRepository {
  final AppealDataSource _datasource;

  ChargeLocationAppealRepositoryImpl(this._datasource);

  @override
  Future<Either<Failure, GenericPagination<IdNameEntity>>> getAppeals(
      {required String next, required String stationType}) async {
    try {
      final result = await _datasource.getAppeals(next: next, stationType: stationType);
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
  Future<Either<Failure, void>> sendAppeal(
      {required int location, required String appeal, required String stationType, required int appealId}) async {
    try {
      final result = await _datasource.sendAppeal(
          location: location, appeal: appeal, stationType: stationType, appealId: appealId);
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
