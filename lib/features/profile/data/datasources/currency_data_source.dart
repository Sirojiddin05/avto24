import 'package:dio/dio.dart';
import 'package:i_watt_app/core/error/exception_handler.dart';
import 'package:i_watt_app/features/common/data/models/error_model.dart';
import 'package:i_watt_app/features/common/data/models/generic_pagination.dart';
import 'package:i_watt_app/features/profile/data/models/currency_model.dart';
import 'package:i_watt_app/features/profile/data/models/user_model.dart';

abstract class CurrencyDataSource {
  Future<CurrencyModel> determineCurrency(double userLatitude, double userLongitude);
  Future<GenericPagination<CurrencyModel>> getCurrencies({String next = ''});
  Future<UserModel> setCurrency({required String currencyCode});
}

class CurrencyDataSourceImpl implements CurrencyDataSource {
  final Dio _dio;

  const CurrencyDataSourceImpl(this._dio);

  @override
  Future<GenericPagination<CurrencyModel>> getCurrencies({String next = ''}) async {
    late final String url;
    if (next.isEmpty) {
      url = 'common/CurrencyList/';
    } else {
      url = next;
    }
    try {
      final response = await _dio.get(url);
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return GenericPagination.fromJson(
          response.data,
          (p0) => CurrencyModel.fromJson(p0 as Map<String, dynamic>),
        );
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
  Future<UserModel> setCurrency({required String currencyCode}) async {
    try {
      final response = await _dio.patch(
        'users/profile-update/',
        data: {'currency': currencyCode},
      );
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
  Future<CurrencyModel> determineCurrency(double userLatitude, double userLongitude) async {
    try {
      final response = await _dio.get(
        'common/CurrencyDetermination/?user_longitude=$userLongitude&user_latitude=$userLatitude',
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return CurrencyModel.fromJson(response.data);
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
