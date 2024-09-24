part of 'location_service_bloc.dart';

@immutable
sealed class UserLocationEvent {
  const UserLocationEvent();
}

class RequestLocationAccess extends UserLocationEvent {
  const RequestLocationAccess();
}

class SetMyPositionEvent extends UserLocationEvent {
  const SetMyPositionEvent({this.forceSet = false});
  final bool forceSet;
}

class CheckIfSettingsTriggered extends UserLocationEvent {}
