import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/data/models/id_name_model.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';

abstract class FacilitiesDataSource {
  Future<List<IdNameEntity>> getFacilities();
}

class FacilitiesDataSourceImpl implements FacilitiesDataSource {
  final Dio _dio;

  FacilitiesDataSourceImpl(this._dio);
  @override
  Future<List<IdNameEntity>> getFacilities() async {
    try {
      final response = await _dio.get(
        'common/FacilityList/',
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        final results = GenericPagination.fromJson(
          {'results': response.data},
          (p0) => IdNameModel.fromJson(p0 as Map<String, dynamic>),
        ).results;
        return results;
      } else {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
    } on DioException catch (e) {
      final type = e.type;
      final message = e.message ?? '';
      throw CustomDioException(
        errorMessage: message,
        type: type,
      );
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }
}
