import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/repositories/appeal_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';

class GetAppealsUseCase implements UseCase<GenericPagination<IdNameEntity>, GetAppealsParams> {
  final AppealRepository repo;

  const GetAppealsUseCase(this.repo);

  @override
  Future<Either<Failure, GenericPagination<IdNameEntity>>> call(GetAppealsParams params) async {
    return await repo.getAppeals(next: params.next, stationType: params.stationType);
  }
}

class GetAppealsParams {
  final String next;
  final String stationType;

  GetAppealsParams({
    required this.next,
    required this.stationType,
  });
}
