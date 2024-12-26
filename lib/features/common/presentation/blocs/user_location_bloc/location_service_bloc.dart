import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/enums/location_permission_status.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';

part 'location_service_event.dart';
part 'location_service_state.dart';

class UserLocationBloc extends Bloc<UserLocationEvent, UserLocationState> {
  UserLocationBloc() : super(const UserLocationState()) {
    on<RequestLocationAccess>(_requestLocationAccess);
    on<CheckIfSettingsTriggered>(_checkIfSettingsTriggered);
    on<SetMyPositionEvent>(_setMyPosition, transformer: droppable());
  }

  void _requestLocationAccess(RequestLocationAccess event, Emitter<UserLocationState> emit) async {
    if (state.locationAccessStatus.isLocationServiceDisabled) {
      emit(state.copyWith(locationSettingsTriggered: true));
      await Geolocator.openLocationSettings();
    } else if (state.locationAccessStatus.isPermissionDenied) {
      emit(state.copyWith(locationSettingsTriggered: true));
      await Geolocator.openAppSettings();
    } else {
      add(const SetMyPositionEvent());
    }
  }

  void _setMyPosition(SetMyPositionEvent event, Emitter<UserLocationState> emit) async {
    emit(state.copyWith(userLocationAccessingStatus: FormzSubmissionStatus.inProgress));
    final locationStatus = await MyFunctions.getWhetherPermissionGranted();
    if (!locationStatus.isPermissionGranted) {
      emit(state.copyWith(
        userLocationAccessingStatus: FormzSubmissionStatus.failure,
        locationAccessStatus: locationStatus,
      ));
    }
    final value = await MyFunctions.getCurrentLocation();
    if (value == null) return;
    if (value.latitude != state.userCurrentLat || value.longitude != state.userCurrentLong || event.forceSet) {
      await StorageRepository.putDouble(StorageKeys.latitude, value.latitude);
      await StorageRepository.putDouble(StorageKeys.longitude, value.longitude);
      emit(
        state.copyWith(
          userLocationAccessingStatus: FormzSubmissionStatus.success,
          userCurrentLat: value.latitude,
          userCurrentLong: value.longitude,
          locationAccessStatus: LocationPermissionStatus.permissionGranted,
        ),
      );
    } else {
      emit(state.copyWith(userLocationAccessingStatus: FormzSubmissionStatus.success));
    }
  }

  void _checkIfSettingsTriggered(CheckIfSettingsTriggered event, Emitter<UserLocationState> emit) async {
    if (state.locationSettingsTriggered) {
      emit(state.copyWith(locationSettingsTriggered: false));
      add(const SetMyPositionEvent());
    }
  }
}
