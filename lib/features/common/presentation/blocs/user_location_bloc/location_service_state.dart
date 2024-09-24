part of 'location_service_bloc.dart';

class UserLocationState extends Equatable {
  const UserLocationState({
    this.userLocationAccessingStatus = FormzSubmissionStatus.initial,
    this.locationAccessStatus = LocationPermissionStatus.permissionGranted,
    this.userCurrentLat = 0,
    this.userCurrentLong = 0,
    this.locationSettingsTriggered = false,
  });

  final FormzSubmissionStatus userLocationAccessingStatus;
  final LocationPermissionStatus locationAccessStatus;
  final double userCurrentLat;
  final double userCurrentLong;
  final bool locationSettingsTriggered;

  UserLocationState copyWith({
    FormzSubmissionStatus? userLocationAccessingStatus,
    double? userCurrentLat,
    double? userCurrentLong,
    bool? locationSettingsTriggered,
    LocationPermissionStatus? locationAccessStatus,
  }) {
    return UserLocationState(
      userCurrentLat: userCurrentLat ?? this.userCurrentLat,
      userCurrentLong: userCurrentLong ?? this.userCurrentLong,
      locationSettingsTriggered: locationSettingsTriggered ?? this.locationSettingsTriggered,
      locationAccessStatus: locationAccessStatus ?? this.locationAccessStatus,
      userLocationAccessingStatus: userLocationAccessingStatus ?? this.userLocationAccessingStatus,
    );
  }

  @override
  List<Object> get props => [
        userLocationAccessingStatus,
        locationAccessStatus,
        userCurrentLat,
        userCurrentLong,
        locationSettingsTriggered,
      ];
}
