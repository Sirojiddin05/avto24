import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/about_us_repository.dart';

class GetTelegramLinkUseCase implements UseCase<String, NoParams> {
  final AboutUsRepository repository;

  GetTelegramLinkUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(NoParams params) async => await repository.getTelegramLink();
}
