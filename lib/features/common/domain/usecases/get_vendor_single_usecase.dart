import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';
import 'package:i_watt_app/features/common/domain/repositories/vendors_repository.dart';

class GetVendorSingleUseCase implements UseCase<IdNameEntity, int> {
  final VendorsRepository repository;
  GetVendorSingleUseCase(this.repository);
  @override
  Future<Either<Failure, IdNameEntity>> call(int params) async {
    return repository.getVendorSingle(id: params);
  }
}
