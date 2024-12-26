import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/third_party_party_systems_auth_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/profile/data/models/user_model.dart';

abstract class ProfileDatasource {
  Future<UserModel> getUserData();

  Future<UserModel> updateProfile({required UserModel user});

  Future<void> deleteAccount();
}

class ProfileDatasourceImpl implements ProfileDatasource {
  final Dio _dio;
  final Dio iWattDio;
  final ThirdPartySystemsAuthDataSource thirdPartySystemsAuthService;

  const ProfileDatasourceImpl(this._dio, this.iWattDio, this.thirdPartySystemsAuthService);

  @override
  Future<UserModel> getUserData() async {
    try {
      final response = await _dio.get(
        'users/profile-detail/',
      );

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        final iWattResponse = await getIWattUserData();
        if (iWattResponse.id != -1) {
          response.data['balance'] = iWattResponse.balance;
        }
        return UserModel.fromJson(response.data);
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
  Future<UserModel> updateProfile({required UserModel user}) async {
    final data = user.toJson()..remove('photo');
    data.removeWhere((key, value) => value == null || value == '');
    if (!user.photo.contains('https:')) {
      data.putIfAbsent("photo", () => user.photo.isEmpty ? '' : MultipartFile.fromFileSync(user.photo));
    }
    FormData formData = FormData.fromMap(data);
    try {
      final response = await _dio.patch('users/profile-update/', data: formData);
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return UserModel.fromJson(response.data);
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
  Future<void> deleteAccount() async {
    try {
      final response = await _dio.delete(
        'users/profile-delete/',
      );
      if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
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

  Future<UserModel> getIWattUserData() async {
    try {
      final iWattAccessToken = StorageRepository.getString(StorageKeys.iWattAccessToken);
      final accessToken = StorageRepository.getString(StorageKeys.accessToken);
      if (iWattAccessToken.isEmpty) {
        final result = await thirdPartySystemsAuthService.getIWattToken(accessToken);
        if (!result) {
          return const UserModel();
        }
      }
      final response = await iWattDio.get('users/profile-detail/');
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return UserModel.fromJson(response.data);
      } else {
        return const UserModel();
      }
    } catch (e) {
      return const UserModel();
    }
  }
}
