import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';
import 'package:i_watt_app/features/common/domain/repositories/facilities_repository.dart';

class GetFacilitiesUseCase implements UseCase<List<IdNameEntity>, NoParams> {
  final FacilitiesRepository repository;
  GetFacilitiesUseCase(this.repository);
  @override
  Future<Either<Failure, List<IdNameEntity>>> call(NoParams params) async {
    return repository.getFacilities();
  }
}
