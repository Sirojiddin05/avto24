import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/getModels_param_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/car_brand_repository.dart';

class GetModelsUseCase implements UseCase<GenericPagination<IdNameEntity>, GetModelsParamEntity> {
  final CarBrandsRepository repository;
  GetModelsUseCase(this.repository);
  @override
  Future<Either<Failure, GenericPagination<IdNameEntity>>> call(GetModelsParamEntity params) async {
    return await repository.getModels(
      manufacturerId: params.manufacturerId,
      next: params.next,
    );
  }
}
