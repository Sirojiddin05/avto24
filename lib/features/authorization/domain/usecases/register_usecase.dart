import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/authorization/domain/entities/register_params_entity.dart';
import 'package:i_watt_app/features/authorization/domain/repositories/sign_in_repository.dart';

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
