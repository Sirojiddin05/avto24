part of 'map_bloc.dart';

abstract class MapEvent {
  const MapEvent();
}

class RequestLocationAccess extends MapEvent {
  const RequestLocationAccess();
}

class SetLocationAccessStateEvent extends MapEvent {
  final LocationPermissionStatus status;
  const SetLocationAccessStateEvent({required this.status});
}

class SetMyPositionEvent extends MapEvent {
  const SetMyPositionEvent({this.forceSet = false});
  final bool forceSet;
}

class InitializeMapControllerEvent extends MapEvent {
  const InitializeMapControllerEvent({required this.mapController, required this.context});

  final MapboxMap mapController;
  final BuildContext context;
}

class CheckIfSettingsTriggered extends MapEvent {}

class ChangeLuminosityStateEvent extends MapEvent {
  const ChangeLuminosityStateEvent({required this.hasLuminosity});

  final bool hasLuminosity;
}

class SetCarOnMapEvent extends MapEvent {
  const SetCarOnMapEvent({required this.carOnMap});

  final CarOnMap carOnMap;
}

class SetPresentPlaceMarks extends MapEvent {
  const SetPresentPlaceMarks(this.locations);

  final List<ChargeLocationEntity> locations;
}

class ZoomInEvent extends MapEvent {
  const ZoomInEvent();
}

class ZoomOutEvent extends MapEvent {
  const ZoomOutEvent();
}

class CameraMovedEvent extends MapEvent {
  const CameraMovedEvent();
}

class SetMapStyleEvent extends MapEvent {
  const SetMapStyleEvent({required this.mapStyle});
  final MapStylesEnum mapStyle;
}

class SetLocationSingleOpened extends MapEvent {
  const SetLocationSingleOpened({required this.isOpened});
  final bool isOpened;
}

class GetMapBoxApiKeyEvent extends MapEvent {
  const GetMapBoxApiKeyEvent();
}

class MoveMapCamera extends MapEvent {
  const MoveMapCamera(this.lat, this.long, this.zoom);
  final double lat;
  final double long;
  final double zoom;
}
