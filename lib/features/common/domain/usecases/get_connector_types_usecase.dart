import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/connector_types_repository.dart';

class GetConnectorTypesUseCase implements UseCase<GenericPagination<IdNameEntity>, NoParams> {
  final ConnectorTypesRepository repository;
  GetConnectorTypesUseCase(this.repository);
  @override
  Future<Either<Failure, GenericPagination<IdNameEntity>>> call(NoParams params) async {
    return repository.getConnectorTypes();
  }
}
