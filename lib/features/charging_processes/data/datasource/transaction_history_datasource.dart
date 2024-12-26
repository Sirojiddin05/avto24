import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/models/transaction_model.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/third_party_party_systems_auth_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/data/models/transaction_message_model.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/transaction_message.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

abstract class TransactionHistoryDatasource {
  Future<GenericPagination<TransactionModel>> getTransactionHistory({String next = ''});

  Future<TransactionMessageEntity> getSingleTransaction(int transactionId);
}

class TransactionHistoryDatasourceImpl implements TransactionHistoryDatasource {
  final Dio _dio;

  const TransactionHistoryDatasourceImpl(
    this._dio,
  );

  @override
  Future<GenericPagination<TransactionModel>> getTransactionHistory({String next = ''}) async {
    final baseUrl = next.isNotEmpty ? next : 'chargers/ChargingTransactionList/';
    try {
      final response = await _dio.get(baseUrl);
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return GenericPagination.fromJson(
          response.data,
          (data) => TransactionModel.fromJson(data as Map<String, dynamic>),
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
  Future<TransactionMessageEntity> getSingleTransaction(int transactionId) async {
    try {
      final response = await _dio.get('chargers/ChargingTransactionDetail/$transactionId/');
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        try {
          return TransactionMessageModel.fromJson(response.data);
        } catch (e) {
          print('Error parsing transaction message: $e');
          throw ParsingException(errorMessage: e.toString());
        }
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
