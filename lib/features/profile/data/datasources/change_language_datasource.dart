import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/features/common/data/models/error_model.dart';

abstract class ChangeLanguageDataSource {
  Future<void> changeLanguage({required String languageCode});
}

class ChangeLanguageDataSourceImpl implements ChangeLanguageDataSource {
  final Dio _dio;

  ChangeLanguageDataSourceImpl(this._dio);

  @override
  Future<void> changeLanguage({required String languageCode}) async {
    String code = languageCode;
    if (languageCode == 'ta') code = 'tg';
    if (languageCode == 'ro') code = 'uz';
    if (languageCode == 'ka') code = 'kaa';
    if (languageCode == 'am') code = 'ar';
    try {
      final response = await _dio.patch(
        'users/profile-update/',
        data: {'language': code},
      );
      if (!(response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300)) {
        final error = GenericErrorModel.fromJson(response.data);
        throw ServerException(
          statusCode: error.statusCode,
          errorMessage: error.message,
          error: error.error,
        );
      }
      print('ChangeLanguageDataSourceImpl: changeLanguage: success');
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
}
