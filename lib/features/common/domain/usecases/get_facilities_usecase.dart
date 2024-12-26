import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/facilities_repository.dart';

class GetFacilitiesUseCase implements UseCase<List<IdNameEntity>, NoParams> {
  final FacilitiesRepository repository;
  GetFacilitiesUseCase(this.repository);
  @override
  Future<Either<Failure, List<IdNameEntity>>> call(NoParams params) async {
    return repository.getFacilities();
  }
}
