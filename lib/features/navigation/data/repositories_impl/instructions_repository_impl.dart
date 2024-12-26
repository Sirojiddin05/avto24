import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/navigation/data/datasources/instructions_datasource.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_features_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/repositories/instructions_repository.dart';

class IWattInstructionsRepositoryImpl implements InstructionsRepository {
  final IWattInstructionsDataSource dataSource;

  IWattInstructionsRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, GenericPagination<SliderDataEntity>>> getInstructions(String type) async {
    try {
      final result = await dataSource.getInstructions(type);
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
