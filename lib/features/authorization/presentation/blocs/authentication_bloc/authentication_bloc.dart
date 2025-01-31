import 'dart:async';
import 'dart:io';

import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/enums/authentication_status.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/core_login_use_case.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/register_device_id_key_usecase.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {
  final CoreLoginUseCase loginWithTokenUseCase;
  final RegisterDeviceIdAndKeyUseCase registerDeviceUseCase;
  final Future<String?> Function() loginCallback;

  AuthenticationBloc(
    this.registerDeviceUseCase,
    this.loginWithTokenUseCase,
    this.loginCallback,
  ) : super(const AuthenticationState.unKnown()) {
    on<AuthenticationStatusChanged>((event, emit) async {
      if (event.authenticationStatus.isAuthenticated) {
        // print('registerDeviceAndKey before');
        // await registerDeviceAndKey();
        // await StorageRepository.putBool(key: StorageKeys.isRegisteredOnce, value: true);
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
      if (accessToken.isNotEmpty && (event.token?.isEmpty ?? true)) {
        add(AuthenticationStatusChanged(
            authenticationStatus: AuthenticationStatus.unauthenticated, isRebuild: event.isRebuild));
        return;
      } else if (accessToken.isNotEmpty) {
        add(AuthenticationStatusChanged(
            authenticationStatus: AuthenticationStatus.authenticated, isRebuild: event.isRebuild));
        return;
      }
      if (event.token != null) {
        final result = await loginWithTokenUseCase.call(event.token!);
        if (result.isRight) {
          add(AuthenticationStatusChanged(
              authenticationStatus: AuthenticationStatus.authenticated, isRebuild: event.isRebuild));
        } else {
          add(AuthenticationStatusChanged(
              authenticationStatus: AuthenticationStatus.unauthenticated, isRebuild: false));
        }
        return;
      }
      add(AuthenticationStatusChanged(
          authenticationStatus: AuthenticationStatus.unauthenticated, isRebuild: event.isRebuild));
    });
    on<CallLoginEvent>((event, emit) async {
      final token = await loginCallback();
      emit(state.loading(true));
      if (token != null) {
        add(InAppUserAuthenticated(token, false));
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
