import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/profile/domain/repositories/change_language_repository.dart';

class ChangeLanguageUseCase implements UseCase<void, String> {
  final ChangeLanguageRepository repository;

  const ChangeLanguageUseCase(this.repository);
  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.changeLanguage(languageCode: params);
  }
}
