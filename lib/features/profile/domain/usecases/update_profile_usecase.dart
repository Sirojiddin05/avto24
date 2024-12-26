import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/data/models/user_model.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/user_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/profile_repository.dart';

class UpdateProfileDataUseCase implements UseCase<UserEntity, UserModel> {
  final ProfileRepository repository;
  UpdateProfileDataUseCase(this.repository);
  @override
  Future<Either<Failure, UserEntity>> call(UserModel params) async {
    return await repository.updateProfile(user: params);
  }
}
