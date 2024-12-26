import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';

class CommetaTokenRefreshInterceptor implements Interceptor {
  final Dio dio;

  const CommetaTokenRefreshInterceptor({required this.dio});

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.badResponse && (err.response?.statusCode == 403)) {
      await StorageRepository.deleteString(StorageKeys.accessToken);
      await StorageRepository.deleteString(StorageKeys.commetaAccessToken);
      await StorageRepository.deleteString(StorageKeys.iWattAccessToken);
      await _refreshToken(err.requestOptions.baseUrl);
      if (StorageRepository.getString(StorageKeys.commetaAccessToken).replaceAll('Bearer', '').trim().isNotEmpty) {
        err.requestOptions.headers['Authorization'] = StorageRepository.getString(StorageKeys.commetaAccessToken);
      }
      final response = await _resolveResponse(err.requestOptions);
      handler.resolve(response);
      return;
    }
    handler.next(err);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final accessToken = StorageRepository.getString(StorageKeys.commetaAccessToken);
    options.headers['Authorization'] = accessToken;
    options.headers['Accept-Language'] = StorageRepository.getString(StorageKeys.currentLanguage, defValue: 'uz');
    if (options.headers['Accept-Language'] == 'ta') {
      options.headers['Accept-Language'] = 'tg';
    } else if (options.headers['Accept-Language'] == 'ro') {
      options.headers['Accept-Language'] = 'uz';
    } else if (options.headers['Accept-Language'] == 'ka') {
      options.headers['Accept-Language'] = 'kaa';
    } else if (options.headers['Accept-Language'] == 'am') {
      options.headers['Accept-Language'] = 'ar';
    }
    handler.next(options);
  }

  @override
  Future<void> onResponse(Response response, ResponseInterceptorHandler handler) async {
    final refreshToken = StorageRepository.getString(StorageKeys.commetaRefreshToken);
    if (response.statusCode == 403) {
      if (refreshToken.isEmpty) {
        handler.next(response);
        return;
      }
      await _refreshToken(response.requestOptions.baseUrl);
      final accessToken = StorageRepository.getString(StorageKeys.commetaAccessToken);
      final isTokenRefreshed = accessToken.replaceAll('Bearer', '').trim().isNotEmpty;
      if (isTokenRefreshed) {
        response.requestOptions.headers['Authorization'] = accessToken;
      }
      final resolved = await _resolveResponse(response.requestOptions);
      handler.resolve(resolved);
      return;
    }
    handler.next(response);
  }

  Future<void> _refreshToken(String baseUrl) async {
    if (!needToRefresh()) {
      return;
    }
    final refreshToken = StorageRepository.getString(StorageKeys.refreshToken);
    final commetaRefresh = StorageRepository.getString(StorageKeys.commetaRefreshToken);
    final iWattRefresh = StorageRepository.getString(StorageKeys.iWattRefreshToken);
    final response = await dio.post(
      '${baseUrl}users/token/refresh/',
      data: {
        "refresh": refreshToken,
        "commeta_refresh": commetaRefresh,
        "iwatt_refresh": iWattRefresh,
      },
    );
    if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
      await StorageRepository.putString(StorageKeys.lastTokenRefreshTime, DateTime.now().toLocal().toString());
      await StorageRepository.putString(StorageKeys.accessToken, 'Bearer ${response.data["access"]}');
      await StorageRepository.putString(StorageKeys.refreshToken, '${response.data["refresh"]}');
      await StorageRepository.putString(StorageKeys.commetaAccessToken, 'Bearer ${response.data["commeta_access"]}');
      await StorageRepository.putString(StorageKeys.commetaRefreshToken, '${response.data["commeta_refresh"]}');
      await StorageRepository.putString(StorageKeys.iWattAccessToken, 'Bearer ${response.data["iwatt_access"]}');
      await StorageRepository.putString(StorageKeys.iWattRefreshToken, '${response.data["iwatt_refresh"]}');
    } else {
      await StorageRepository.deleteString(StorageKeys.accessToken);
      await StorageRepository.deleteString(StorageKeys.commetaAccessToken);
      await StorageRepository.deleteString(StorageKeys.iWattAccessToken);
      if (response.statusCode == 401) {
        await StorageRepository.deleteString(StorageKeys.refreshToken);
        await StorageRepository.deleteString(StorageKeys.commetaRefreshToken);
        await StorageRepository.deleteString(StorageKeys.iWattRefreshToken);
      }
    }
  }

  bool needToRefresh() {
    final refresh = StorageRepository.getString(StorageKeys.commetaRefreshToken);
    if (refresh.isEmpty) {
      return false;
    }
    final now = DateTime.now().toLocal();
    final lastTokenRefreshTime = DateTime.tryParse(StorageRepository.getString(StorageKeys.lastTokenRefreshTime));
    if (lastTokenRefreshTime == null) {
      return true;
    }
    final difference = now.difference(lastTokenRefreshTime);
    return difference.inSeconds > 1;
  }

  Future<Response<dynamic>> _resolveResponse(RequestOptions options) async {
    final path = options.path.replaceAll(options.baseUrl, '');
    if (options.data is FormData) {
      FormData formData = FormData();
      final fields = options.data.fields as List<MapEntry<String, String>>;
      formData.fields.addAll(fields);

      for (MapEntry mapFile in options.data.files) {
        formData.files.add(
          MapEntry(
            mapFile.key,
            MultipartFile.fromFileSync(
              fields
                  .firstWhere(
                    (element) => element.key == 'photo_path',
                    orElse: () => const MapEntry('', ''),
                  )
                  .value,
              filename: mapFile.value.filename,
            ),
          ),
        );
      }
      options.data = formData;
    }
    return await dio.request(
      options.baseUrl + path,
      data: options.data,
      queryParameters: options.queryParameters,
      options: Options(
        headers: options.headers,
        method: options.method,
      ),
    );
  }
}
