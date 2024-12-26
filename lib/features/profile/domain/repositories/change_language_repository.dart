import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';

abstract class ChangeLanguageRepository {
  Future<Either<Failure, void>> changeLanguage({required String languageCode});
}
