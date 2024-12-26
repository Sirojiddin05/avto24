import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/location_filter_key_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/location_filter_key_repository.dart';

class GetLocationFilterKeysUseCase extends UseCase<List<LocationFilterKeyEntity>, NoParams> {
  final LocationFilterKeyRepository notificationRepository;

  GetLocationFilterKeysUseCase(this.notificationRepository);

  @override
  Future<Either<Failure, List<LocationFilterKeyEntity>>> call(NoParams params) {
    return notificationRepository.getLocationFilterKeys();
  }
}
