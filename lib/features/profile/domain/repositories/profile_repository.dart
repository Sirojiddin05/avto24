import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/data/models/user_model.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, void>> deleteAccount();

  Future<Either<Failure, UserEntity>> getUserData();

  Future<Either<Failure, UserEntity>> updateProfile({required UserModel user});
}
