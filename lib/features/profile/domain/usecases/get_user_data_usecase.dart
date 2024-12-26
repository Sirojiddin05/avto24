import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/user_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/profile_repository.dart';

class GetUserDataUseCase implements UseCase<UserEntity, NoParams> {
  final ProfileRepository repository;
  GetUserDataUseCase(this.repository);
  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return await repository.getUserData();
  }
}
