import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/repositories/sign_in_repository.dart';

class CoreLoginUseCase implements UseCase<void, String> {
  final SignInRepository repository;
  const CoreLoginUseCase(this.repository);
  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.coreLogin(token: params);
  }
}
