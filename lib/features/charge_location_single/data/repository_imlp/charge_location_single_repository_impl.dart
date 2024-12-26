import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/datasources/charge_location_single_datasource.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/charge_location_single_entity.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/repositories/charge_location_single_repository.dart';

class ChargeLocationSingleRepositoryImpl implements ChargeLocationSingleRepository {
  final ChargeLocationSingleDataSource _datasource;

  const ChargeLocationSingleRepositoryImpl(this._datasource);
  @override
  Future<Either<Failure, ChargeLocationSingleEntity>> getLocationSingle(int id) async {
    try {
      final result = await _datasource.getLocationSingle(id);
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
