import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/entities/register_params_entity.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/repositories/sign_in_repository.dart';

class RegisterUseCase implements UseCase<void, RegisterParams> {
  final SignInRepository repo;
  const RegisterUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(RegisterParams params) async {
    return await repo.register(
      firstName: params.firstName,
      lastName: params.lastName,
      middleName: params.middleName,
    );
  }
}
