import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/third_party_party_systems_auth_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/data/models/id_name_model.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

abstract class AppealDataSource {
  Future<GenericPagination<IdNameModel>> getAppeals({required String next, required String stationType});

  Future<void> sendAppeal({
    required int location,
    required String appeal,
    required String stationType,
    required int appealId,
  });
}

class ChargeLocationAppealDataSourceImpl extends AppealDataSource {
  final Dio dioAutoUz;
  final Dio dioIWatt;
  final ThirdPartySystemsAuthDataSource thirdPartySystemsAuthService;

  ChargeLocationAppealDataSourceImpl(this.dioAutoUz, this.dioIWatt, this.thirdPartySystemsAuthService);

  @override
  Future<void> sendAppeal({
    required int location,
    required int appealId,
    required String appeal,
    required String stationType,
  }) async {
    Map<String, dynamic> data = {};
    try {
      if (stationType == 'charger') {
        final iWattAccessToken = StorageRepository.getString(StorageKeys.iWattAccessToken);
        final accessToken = StorageRepository.getString(StorageKeys.accessToken);
        if (iWattAccessToken.isEmpty) {
          final result = await thirdPartySystemsAuthService.getIWattToken(accessToken);
          if (!result) {
            throw ServerException(
              error: "",
              statusCode: 400,
              errorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request,
            );
          }
        }
        data.putIfAbsent('name', () => appeal);
        data.putIfAbsent('charge_point', () => location);
        final response = await dioIWatt.post('common/UserAppealCreate/', data: data);
        if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
          final error = GenericErrorModel.fromJson(response.data);
          throw ServerException(
            statusCode: error.statusCode,
            errorMessage: error.message,
            error: error.error,
          );
        }
      } else {
        data.putIfAbsent('station', () => location);
        if (appealId == 0) {
          data.putIfAbsent('text', () => appeal);
        } else {
          data.putIfAbsent('type', () => appealId);
        }

        final response = await dioAutoUz.post('common/UserAppealCreate/', data: data);
        if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
          final error = GenericErrorModel.fromJson(response.data);
          throw ServerException(
            statusCode: error.statusCode,
            errorMessage: error.message,
            error: error.error,
          );
        }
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
  Future<GenericPagination<IdNameModel>> getAppeals({required String next, required String stationType}) async {
    final baseUrl = next.isEmpty ? 'common/AppealTypeList/' : next;

    try {
      if (stationType == 'charger') {
        final response = await dioIWatt.get(baseUrl);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return GenericPagination.fromJson(response.data, (p0) => IdNameModel.fromJson(p0 as Map<String, dynamic>));
        } else {
          final error = GenericErrorModel.fromJson(response.data);
          throw ServerException(
            statusCode: error.statusCode,
            errorMessage: error.message,
            error: error.error,
          );
        }
      } else {
        final response = await dioAutoUz.get(baseUrl);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return GenericPagination.fromJson(response.data, (p0) => IdNameModel.fromJson(p0 as Map<String, dynamic>));
        } else {
          final error = GenericErrorModel.fromJson(response.data);
          throw ServerException(
            statusCode: error.statusCode,
            errorMessage: error.message,
            error: error.error,
          );
        }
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
