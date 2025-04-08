import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

extension DioExceptionExtension on DioExceptionType {
  bool get isConnectionError {
    if (this == DioExceptionType.connectionTimeout) {
      return true;
    }
    if (this == DioExceptionType.sendTimeout) {
      return true;
    }
    if (this == DioExceptionType.receiveTimeout) {
      return true;
    }
    if (this == DioExceptionType.connectionError) {
      return true;
    }
    return false;
  }

  bool get isServerError {
    if (this == DioExceptionType.badResponse) {
      return true;
    }
    if (this == DioExceptionType.badCertificate) {
      return true;
    }
    if (this == DioExceptionType.unknown) {
      return true;
    }
    return false;
  }

  String get message {
    if (isConnectionError) {
      return NavigatorLocaleKeys.check_connection.tr();
    } else if (isServerError) {
      return NavigatorLocaleKeys.server_problems.tr();
    } else {
      return NavigatorLocaleKeys.request_canceled.tr();
    }
  }
}
