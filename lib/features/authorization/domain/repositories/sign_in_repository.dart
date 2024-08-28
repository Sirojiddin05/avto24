import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/util/either.dart';

abstract class SignInRepository {
  Future<Either<Failure, String>> loginWithPhoneNumber({required String phone});
  Future<Either<Failure, bool>> verifyPhoneNumber(
      {required String code, required String phone, required String session, required String type});
  Future<Either<Failure, void>> loginWithQr({required String token});
  Future<Either<Failure, String>> getTelegramBotLink();
  Future<Either<Failure, void>> loginWithTelegram({required String code});
}
