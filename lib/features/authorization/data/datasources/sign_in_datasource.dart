import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/third_party_party_systems_auth_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';

abstract class SignInDataSource {
  Future<String> loginWithPhoneNumber({required String phone});
  Future<void> coreLogin({required String token});
  Future<bool> verifyPhoneNumber(
      {required String code, required String phone, required String session, required String type});
  Future<void> loginWithQr({required String token});
  Future<Map<String, String>> getTelegramBotLink();
  Future<bool> loginWithTelegram({required Map<String, String> code});
  Future<void> register({required String firstName, required String lastName, required String middleName});
}

class SignInDataSourceImpl extends SignInDataSource {
  final Dio _dio;
  final ThirdPartySystemsAuthDataSource thirdPartyAuthService;
  String accessToken = '';
  String refreshToken = '';

  SignInDataSourceImpl(this._dio, this.thirdPartyAuthService);

  @override
  Future<String> loginWithPhoneNumber({required String phone}) async {
    try {
      final response = await _dio.post(
        'users/login/',
        data: {'phone': '+998${phone.replaceAll(' ', '')}'},
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return response.data['session'];
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<bool> verifyPhoneNumber({
    required String code,
    required String phone,
    required String session,
    required String type,
  }) async {
    try {
      final response = await _dio.post(
        'users/login/confirm/',
        data: {
          "type_": type,
          "phone": "+998${phone.replaceAll(' ', '')}",
          "code": code,
          "session": session,
        },
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        final isNew = response.data["is_new"];
        accessToken = 'Bearer ${response.data[StorageKeys.accessToken]}';
        refreshToken = '${response.data[StorageKeys.refreshToken]}';
        if (!isNew) {
          await thirdPartyAuthService.getCommetaToken(accessToken);
          await thirdPartyAuthService.getIWattToken(accessToken);
          await StorageRepository.putString(StorageKeys.accessToken, accessToken);
          await StorageRepository.putString(StorageKeys.refreshToken, refreshToken);
          return isNew;
        }
        return isNew;
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> loginWithQr({required String token}) async {
    try {
      final response = await _dio.post(
        'users/token/refresh/',
        data: {"refresh": token},
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        accessToken = 'Bearer ${response.data['access']}';
        refreshToken = '${response.data['refresh']}';
        await StorageRepository.putString(StorageKeys.accessToken, accessToken);
        await StorageRepository.putString(StorageKeys.refreshToken, refreshToken);
        await thirdPartyAuthService.getCommetaToken(accessToken);
        await thirdPartyAuthService.getIWattToken(accessToken);
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<Map<String, String>> getTelegramBotLink() async {
    try {
      final response = await _dio.getUri(Uri.parse("https://navigator-api.avto-24.uz/telegram-auth/telegram-bot/"));
      if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }

      return {
        "telegram_url": response.data['telegram_url'],
        "session": response.data['session'],
      };
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<bool> loginWithTelegram({required Map<String, String> code}) async {
    try {
      final response = await _dio.postUri(
        Uri.parse("https://navigator-api.avto-24.uz/telegram-auth/telegram-bot/"),
        data: {
          "code": code['code'],
          "session": code['session'],
        },
      );
      if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
      final isNew = response.data["is_new"];
      accessToken = 'Bearer ${response.data[StorageKeys.accessToken]}';
      refreshToken = '${response.data[StorageKeys.refreshToken]}';
      if (!isNew) {
        await thirdPartyAuthService.getCommetaToken(accessToken);
        await thirdPartyAuthService.getIWattToken(accessToken);
        await StorageRepository.putString(StorageKeys.accessToken, accessToken);
        await StorageRepository.putString(StorageKeys.refreshToken, refreshToken);
        return isNew;
      }
      return isNew;
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> register({required String firstName, required String lastName, required String middleName}) async {
    try {
      final response = await _dio.patch(
        'users/profile-update/',
        options: Options(
          headers: {
            'Authorization': accessToken,
          },
        ),
        data: {
          "first_name": firstName,
          "last_name": lastName,
          "middle_name": middleName,
        },
      );
      if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
      await thirdPartyAuthService.getCommetaToken(accessToken);
      await thirdPartyAuthService.getIWattToken(accessToken);
      await StorageRepository.putString(StorageKeys.accessToken, accessToken);
      await StorageRepository.putString(StorageKeys.refreshToken, refreshToken);
      return;
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }

  @override
  Future<void> coreLogin({required String token}) async {
    try {
      final response = await _dio.post(
        'users/avto24-core-login/',
        data: {"webtoken": token},
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        accessToken = 'Bearer ${response.data['access']}';
        refreshToken = '${response.data['refresh']}';
        await StorageRepository.putString(StorageKeys.accessToken, accessToken);
        await StorageRepository.putString(StorageKeys.refreshToken, refreshToken);
        await thirdPartyAuthService.getCommetaToken(accessToken);
        await thirdPartyAuthService.getIWattToken(accessToken);
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(errorMessage: message, type: type);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }
}
