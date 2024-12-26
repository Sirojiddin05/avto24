import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_features_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/repositories/instructions_repository.dart';

class GetInstructionsUseCase implements UseCase<GenericPagination<SliderDataEntity>, String> {
  final InstructionsRepository repo;

  const GetInstructionsUseCase(this.repo);

  @override
  Future<Either<Failure, GenericPagination<SliderDataEntity>>> call(String params) async {
    return await repo.getInstructions(params);
  }
}
