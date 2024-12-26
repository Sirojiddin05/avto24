import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/repositories/sign_in_repository.dart';

class LoginWithTelegramUseCase implements UseCase<bool, Map<String, String>> {
  final SignInRepository repository;
  const LoginWithTelegramUseCase(this.repository);
  @override
  Future<Either<Failure, bool>> call(Map<String, String> params) async {
    return await repository.loginWithTelegram(code: params);
  }
}
