import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/data/datasources/sign_in_datasource.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/repositories/sign_in_repository.dart';

class SignInRepositoryImpl implements SignInRepository {
  final SignInDataSource _dataSource;

  SignInRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, String>> loginWithPhoneNumber({required String phone}) async {
    try {
      final result = await _dataSource.loginWithPhoneNumber(phone: phone);
      return Right(result);
    } on ServerException catch (e) {
      final message = e.errorMessage;
      return Left(ServerFailure(errorMessage: e.errorMessage, error: e.error));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyPhoneNumber(
      {required String code, required String phone, required String session, required String type}) async {
    try {
      final result = await _dataSource.verifyPhoneNumber(
        code: code,
        phone: phone,
        session: session,
        type: type,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage, error: e.error));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, void>> loginWithQr({required String token}) async {
    try {
      final result = await _dataSource.loginWithQr(token: token);
      return Right(result);
    } on ServerException catch (e) {
      final message = e.errorMessage;
      return Left(ServerFailure(errorMessage: message, error: e.error));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, Map<String, String>>> getTelegramBotLink() async {
    try {
      final result = await _dataSource.getTelegramBotLink();
      return Right(result);
    } on ServerException catch (e) {
      final message = e.errorMessage;
      return Left(ServerFailure(errorMessage: message, error: e.error));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, bool>> loginWithTelegram({required Map<String, String> code}) async {
    try {
      final result = await _dataSource.loginWithTelegram(code: code);
      return Right(result);
    } on ServerException catch (e) {
      final message = e.errorMessage;
      return Left(ServerFailure(errorMessage: message, error: e.error));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, void>> register(
      {required String firstName, required String lastName, required String middleName}) async {
    try {
      final result = await _dataSource.register(firstName: firstName, lastName: lastName, middleName: middleName);
      return Right(result);
    } on ServerException catch (e) {
      final message = e.errorMessage;
      return Left(ServerFailure(errorMessage: message, error: e.error));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }

  @override
  Future<Either<Failure, void>> coreLogin({required String token}) async {
    try {
      final result = await _dataSource.coreLogin(token: token);
      return Right(result);
    } on ServerException catch (e) {
      final message = e.errorMessage;
      return Left(ServerFailure(errorMessage: message, error: e.error));
    } on CustomDioException catch (e) {
      final message = e.type.message;
      return Left(DioFailure(errorMessage: message));
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    }
  }
}
