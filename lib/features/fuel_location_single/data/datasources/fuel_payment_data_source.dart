import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/station_column_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_transaction_id_use_case.dart';
import 'package:dio/dio.dart';

abstract class FuelPaymentDataSource {
  Future<GenericPagination<StationColumnModel>> getFuelStationData({required int id});

  Future<String> getTransactionId(GetTransactionIdParams params);
}

class FuelPaymentDataSourceImpl implements FuelPaymentDataSource {
  final Dio dio;

  FuelPaymentDataSourceImpl({required this.dio});

  @override
  Future<GenericPagination<StationColumnModel>> getFuelStationData({required int id}) async {
    try {
      final response = await dio.get('zapravka/StationColumn/$id/');
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return GenericPagination.fromJson(
            response.data, (p0) => StationColumnModel.fromJson(p0 as Map<String, dynamic>));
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
  Future<String> getTransactionId(GetTransactionIdParams params) async {
    try {
      final response = await dio.post(
        'zapravka/StationColumn/CreateCheck',
        data: {"column_fuel_id": params.columnFuelId, "amount": params.amount, "litr": params.litre},
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return response.data["cheque_id"];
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
