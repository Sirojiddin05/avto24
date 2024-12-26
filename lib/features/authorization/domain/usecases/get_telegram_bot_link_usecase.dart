import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/repositories/sign_in_repository.dart';

class GetTelegramBotLinkUseCase implements UseCase<Map<String, String>, NoParams> {
  final SignInRepository repository;
  const GetTelegramBotLinkUseCase(this.repository);
  @override
  Future<Either<Failure, Map<String, String>>> call(NoParams params) async {
    return await repository.getTelegramBotLink();
  }
}
