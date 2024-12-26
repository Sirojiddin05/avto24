import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/facilities_data_source.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/facilities_repository.dart';

class FacilitiesRepositoryImpl extends FacilitiesRepository {
  final FacilitiesDataSource _dataSource;

  FacilitiesRepositoryImpl(this._dataSource);
  @override
  Future<Either<Failure, List<IdNameEntity>>> getFacilities() async {
    try {
      final result = await _dataSource.getFacilities();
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
