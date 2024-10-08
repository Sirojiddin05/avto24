// part of 'map_bloc.dart';
//
// abstract class MapEvent {
//   const MapEvent();
// }
//
// class InitializeMapControllerEvent extends MapEvent {
//   const InitializeMapControllerEvent(
//       {
//       // required this.mapController,
//       required this.context});
//
//   // final MapboxMap mapController;
//   final BuildContext context;
// }
//
// class ChangeLuminosityStateEvent extends MapEvent {
//   const ChangeLuminosityStateEvent({required this.hasLuminosity});
//
//   final bool hasLuminosity;
// }
//
// class SetCarOnMapEvent extends MapEvent {
//   const SetCarOnMapEvent({required this.carOnMap});
//
//   final CarOnMap carOnMap;
// }
//
// class SetPresentPlaceMarks extends MapEvent {
//   const SetPresentPlaceMarks(this.locations);
//
//   final List<ChargeLocationEntity> locations;
// }
//
// class ZoomInEvent extends MapEvent {
//   const ZoomInEvent();
// }
//
// class ZoomOutEvent extends MapEvent {
//   const ZoomOutEvent();
// }
//
// class CameraMovedEvent extends MapEvent {
//   const CameraMovedEvent();
// }
//
// // class MapStyleSetEvent extends MapEvent {
// //   const MapStyleSetEvent({required this.mapStyle});
// //   final MapStylesEnum mapStyle;
// // }
//
// class SetLocationSingleOpened extends MapEvent {
//   const SetLocationSingleOpened({required this.isOpened});
//   final bool isOpened;
// }
//
// class GetMapBoxApiKeyEvent extends MapEvent {
//   const GetMapBoxApiKeyEvent();
// }
//
// class MapCameraMovedEvent extends MapEvent {
//   const MapCameraMovedEvent(this.lat, this.long, this.zoom);
//   final double lat;
//   final double long;
//   final double zoom;
// }
//
// class SetUserLocationEvent extends MapEvent {
//   const SetUserLocationEvent({required this.lat, required this.long});
//   final double lat;
//   final double long;
// }
