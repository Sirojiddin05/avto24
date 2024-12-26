import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/vendors_repository.dart';

class GetVendorSingleUseCase implements UseCase<IdNameEntity, int> {
  final VendorsRepository repository;
  GetVendorSingleUseCase(this.repository);
  @override
  Future<Either<Failure, IdNameEntity>> call(int params) async {
    return repository.getVendorSingle(id: params);
  }
}
