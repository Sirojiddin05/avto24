import 'dart:async';
import 'dart:io';

import 'package:avto_24_navigator_package/features/authorization/domain/usecases/core_login_use_case.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/enums/authentication_status.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/get_authentication_status.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/register_device_id_key_usecase.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {
  final GetAuthenticationStatusUseCase _statusUseCase;
  final CoreLoginUseCase loginWithTokenUseCase;
  final RegisterDeviceIdAndKeyUseCase registerDeviceUseCase;

  AuthenticationBloc(
    this._statusUseCase,
    this.registerDeviceUseCase,
    this.loginWithTokenUseCase,
  ) : super(const AuthenticationState.unKnown()) {
    on<AuthenticationStatusChanged>((event, emit) async {
      if (event.authenticationStatus.isAuthenticated) {
        print('registerDeviceAndKey before');
        await registerDeviceAndKey();
        await StorageRepository.putBool(key: StorageKeys.isRegisteredOnce, value: true);
        emit(AuthenticationState.authenticated(event.isRebuild));
      } else if (event.authenticationStatus.isUnAuthenticated) {
        await StorageRepository.deleteString(StorageKeys.accessToken);
        await StorageRepository.deleteString(StorageKeys.refreshToken);
        await StorageRepository.deleteString(StorageKeys.commetaAccessToken);
        await StorageRepository.deleteString(StorageKeys.commetaRefreshToken);
        emit(AuthenticationState.unauthenticated(event.isRebuild));
      } else if (event.authenticationStatus.isUnKnown) {
        emit(const AuthenticationState.unKnown());
      }
    });

    on<InAppUserAuthenticated>((event, emit) async {
      final accessToken = StorageRepository.getString(StorageKeys.accessToken);
      if (accessToken.isNotEmpty) {
        add(AuthenticationStatusChanged(authenticationStatus: AuthenticationStatus.authenticated, isRebuild: true));
        return;
      }
      if (event.token != null) {
        final result = await loginWithTokenUseCase.call(event.token!);
        if (result.isRight) {
          add(AuthenticationStatusChanged(authenticationStatus: AuthenticationStatus.authenticated, isRebuild: true));
        } else {
          add(AuthenticationStatusChanged(
              authenticationStatus: AuthenticationStatus.unauthenticated, isRebuild: false));
        }
      }
    });
  }

  Future<void> registerDeviceAndKey() async {
    late final String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
      print("fcmToken $fcmToken");
      final device = DeviceInfoPlugin();
      late final String? deviceId;
      late final String type;
      if (Platform.isAndroid) {
        final info = await device.androidInfo;
        deviceId = info.id;
        type = 'android';
      } else {
        final info = await device.iosInfo;
        deviceId = info.identifierForVendor;
        type = 'ios';
      }
      await registerDeviceUseCase.call(
        RegisterDeviceIdAndKeyParamsEntity(
          registrationId: fcmToken ?? '',
          deviceId: deviceId,
          deviceType: type,
        ),
      );
    } catch (e) {
      print('getToken error: $e');
    }
  }
}
