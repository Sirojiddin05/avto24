import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/models/in_progress_charging_model.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/models/start_charging_process_response_model.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/start_process_param_entity.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/third_party_party_systems_auth_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

abstract class ChargingProcessDataSource {
  Future<CommandResultResponseModel> startChargingProcess({required StartProcessParamEntity params});

  Future<CommandResultResponseModel> stopChargingProcess({required int transactionId});

  Future<GenericPagination<InProgressChargingModel>> getChargingProcesses();
}

class ChargingProcessDataSourceImpl implements ChargingProcessDataSource {
  final Dio _dio;
  final ThirdPartySystemsAuthDataSource thirdPartySystemsAuthService;

  const ChargingProcessDataSourceImpl(this._dio, this.thirdPartySystemsAuthService);

  @override
  Future<CommandResultResponseModel> startChargingProcess({required StartProcessParamEntity params}) async {
    final iWattAccessToken = StorageRepository.getString(StorageKeys.iWattAccessToken);
    final accessToken = StorageRepository.getString(StorageKeys.accessToken);
    if (iWattAccessToken.isEmpty) {
      final result = await thirdPartySystemsAuthService.getIWattToken(accessToken);
      if (!result) {
        throw ServerException(
          statusCode: 400,
          errorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request,
          error: '',
        );
      }
    }
    Map<String, dynamic> data = {};
    data.putIfAbsent('connector', () => params.connectionId);
    data.putIfAbsent('is_limited', () => params.isLimited);
    try {
      final response = await _dio.post('chargers/StartChargingCommand/', data: data);
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return CommandResultResponseModel.fromJson(response.data);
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
  Future<CommandResultResponseModel> stopChargingProcess({required int transactionId}) async {
    final iWattAccessToken = StorageRepository.getString(StorageKeys.iWattAccessToken);
    final accessToken = StorageRepository.getString(StorageKeys.accessToken);
    if (iWattAccessToken.isEmpty) {
      final result = await thirdPartySystemsAuthService.getIWattToken(accessToken);
      if (!result) {
        throw ServerException(
          statusCode: 400,
          errorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request,
          error: '',
        );
      }
    }
    Map<String, dynamic> data = {};
    data.putIfAbsent('transaction', () => transactionId);
    try {
      final response = await _dio.post('chargers/StopChargingCommand/', data: data);
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return CommandResultResponseModel.fromJson(response.data);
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
  Future<GenericPagination<InProgressChargingModel>> getChargingProcesses() async {
    try {
      final iWattAccessToken = StorageRepository.getString(StorageKeys.iWattAccessToken);
      final accessToken = StorageRepository.getString(StorageKeys.accessToken);
      if (iWattAccessToken.isEmpty) {
        final result = await thirdPartySystemsAuthService.getIWattToken(accessToken);
        if (!result) {
          throw ServerException(
            statusCode: 400,
            errorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request,
            error: '',
          );
        }
      }
      final response = await _dio.get('chargers/InProgressChargingTransactionList/');
      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        final res = GenericPagination.fromJson(
          {'results': response.data},
          (p0) => InProgressChargingModel.fromJson(p0 as Map<String, dynamic>),
        );
        return res;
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
