import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';

abstract class SignInRepository {
  Future<Either<Failure, String>> loginWithPhoneNumber({required String phone});
  Future<Either<Failure, bool>> verifyPhoneNumber(
      {required String code, required String phone, required String session, required String type});
  Future<Either<Failure, void>> loginWithQr({required String token});
  Future<Either<Failure, void>> coreLogin({required String token});
  Future<Either<Failure, Map<String, String>>> getTelegramBotLink();
  Future<Either<Failure, bool>> loginWithTelegram({required Map<String, String> code});
  Future<Either<Failure, void>> register(
      {required String firstName, required String lastName, required String middleName});
}
