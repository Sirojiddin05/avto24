import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/network/interceptor/commeta_token_refresh.dart';
import 'package:avto_24_navigator_package/core/network/interceptor/iwatt_refresh.dart';
import 'package:avto_24_navigator_package/core/network/interceptor/token_refresh.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';

class DioSettings {
  BaseOptions _dioBaseOptions = BaseOptions(
    baseUrl: AppConstants.baseUrl,
    connectTimeout: const Duration(seconds: 35),
    receiveTimeout: const Duration(seconds: 33),
    followRedirects: false,
    headers: <String, dynamic>{
      'Accept-Language': StorageRepository.getString(StorageKeys.currentLanguage, defValue: 'uz'),
      'Accept-Currency': 'UZS',
      'User-Agent':
          "Dart Dio v5.4.3+1 (navigator.avto24.app app v${StorageRepository.getString(StorageKeys.currentAppVersion)})",
    },
    validateStatus: (status) => status != null && status <= 500,
  );

  BaseOptions _reviewDioOption({String? baseUrl}) => BaseOptions(
        baseUrl: baseUrl ?? AppConstants.commetaBaseUrlProd,
        connectTimeout: const Duration(seconds: 35),
        receiveTimeout: const Duration(seconds: 33),
        followRedirects: false,
        headers: <String, dynamic>{
          'Accept-Language': StorageRepository.getString(StorageKeys.currentLanguage, defValue: 'uz'),
        },
        validateStatus: (status) => status != null && status <= 500,
      );

  BaseOptions _iWattDioOption() => BaseOptions(
        baseUrl: AppConstants.iWattBaseUrl,
        connectTimeout: const Duration(seconds: 35),
        receiveTimeout: const Duration(seconds: 33),
        followRedirects: false,
        headers: <String, dynamic>{
          'Accept-Language': StorageRepository.getString(StorageKeys.currentLanguage, defValue: 'uz'),
          'User-Agent':
              "Dart Dio v5.4.3+1 (navigator.avto24.app app v${StorageRepository.getString(StorageKeys.currentAppVersion)})",
        },
        validateStatus: (status) => status != null && status <= 500,
      );

  void setBaseOptions({String? lang}) {
    _dioBaseOptions = BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 35),
      receiveTimeout: const Duration(seconds: 33),
      headers: <String, dynamic>{'Accept-Language': lang},
      followRedirects: false,
      validateStatus: (status) => status != null && status <= 500,
    );
  }

  BaseOptions get dioBaseOptions => _dioBaseOptions;

  Dio reviewDio({String? baseUrl}) {
    final dio = Dio(
      _reviewDioOption(baseUrl: baseUrl),
    );
    dio.interceptors.addAll(
      [
        LogInterceptor(
          responseBody: true,
          requestBody: true,
          request: true,
          requestHeader: true,
          logPrint: (object) {
            if (kDebugMode) {
              log(object.toString());
            }
          },
        ),
        CommetaTokenRefreshInterceptor(dio: dio)
      ],
    );
    return dio;
  }

  Dio get iWattDio {
    final dio = Dio(
      _iWattDioOption(),
    );
    dio.interceptors.addAll(
      [
        LogInterceptor(
          responseBody: true,
          requestBody: true,
          request: true,
          requestHeader: true,
          logPrint: (object) {
            if (kDebugMode) {
              log(object.toString());
            }
            print(object.toString());
          },
        ),
        IWattTokenRefreshInterceptor(dio: dio)
      ],
    );
    return dio;
  }

  Dio get dio {
    final dio = Dio(
      _dioBaseOptions,
    );
    dio.interceptors.addAll(
      [
        LogInterceptor(
          responseBody: true,
          requestBody: true,
          request: true,
          requestHeader: true,
          logPrint: (object) {
            if (kDebugMode) {
              log(object.toString());
            }
          },
        ),
        TokenRefreshInterceptor(dio: dio),
      ],
    );

    return dio;
  }
}
