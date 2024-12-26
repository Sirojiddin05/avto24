import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/get_manufacturers_param_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/car_brand_repository.dart';

class GetManufacturersUseCase implements UseCase<GenericPagination<IdNameEntity>, GetManufacturersParamEntity> {
  final CarBrandsRepository repository;
  GetManufacturersUseCase(this.repository);
  @override
  Future<Either<Failure, GenericPagination<IdNameEntity>>> call(GetManufacturersParamEntity params) async {
    return await repository.getManufacturers(
      searchQuery: params.searchQuery,
      next: params.next,
    );
  }
}
