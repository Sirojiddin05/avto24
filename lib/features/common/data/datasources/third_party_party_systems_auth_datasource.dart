import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';

abstract class ThirdPartySystemsAuthDataSource {
  Future<bool> getCommetaToken(String accessToken);
  Future<bool> getIWattToken(String accessToken);
}

class ThirdPartySystemsAuthDataSourceImpl implements ThirdPartySystemsAuthDataSource {
  final Dio dio;
  ThirdPartySystemsAuthDataSourceImpl({required this.dio});
  @override
  Future<bool> getCommetaToken(String accessToken) async {
    try {
      final data = await getDeviceInfo();
      final response = await dio.post(
        'users/token/obtain-commeta-token/',
        options: Options(
          headers: {
            'Authorization': accessToken,
          },
        ),
        data: data,
      );
      if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
        return false;
      }
      await StorageRepository.putString(StorageKeys.commetaAccessToken, 'Bearer ${response.data['access']}');
      await StorageRepository.putString(StorageKeys.commetaRefreshToken, '${response.data['refresh']}');
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> getIWattToken(String accessToken) async {
    final data = await getDeviceInfo();
    try {
      final response = await dio.post(
        'users/token/obtain-iwatt-token/',
        options: Options(
          headers: {
            'Authorization': accessToken,
          },
        ),
        data: data,
      );
      if (!(response.statusCode! >= 200 && response.statusCode! < 300)) {
        return false;
      }
      await StorageRepository.putString(StorageKeys.iWattAccessToken, 'Bearer ${response.data['access']}');
      await StorageRepository.putString(StorageKeys.iWattRefreshToken, '${response.data['refresh']}');
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<Map<String, dynamic>> getDeviceInfo() async {
    late final String deviceId;
    late final String deviceModel;
    if (Platform.isAndroid) {
      final deviceInfo = await DeviceInfoPlugin().androidInfo;
      deviceId = deviceInfo.id;
      deviceModel = deviceInfo.model;
    } else {
      final deviceInfo = await DeviceInfoPlugin().iosInfo;
      deviceId = deviceInfo.identifierForVendor ?? '';
      deviceModel = deviceInfo.model;
    }
    return {
      "device_id": deviceId,
      "device_model": deviceModel,
    };
  }
}
