part of 'map_bloc.dart';

abstract class MapEvent {
  const MapEvent();
}

class InitializeMapControllerEvent extends MapEvent {
  const InitializeMapControllerEvent({required this.mapController, required this.context});

  final MapLibreMapController mapController;
  final BuildContext context;
}

class ChangeLuminosityStateEvent extends MapEvent {
  const ChangeLuminosityStateEvent({required this.hasLuminosity});

  final bool hasLuminosity;
}

class SetCarOnMapEvent extends MapEvent {
  const SetCarOnMapEvent({required this.carOnMap});

  final CarOnMap carOnMap;
}

class SetPresentPlaceMarks extends MapEvent {
  const SetPresentPlaceMarks(
    this.chargeLocations,
    this.fuelLocations,
  );

  final List<ChargeLocationEntity> chargeLocations;
  final List<FuelLocationEntity> fuelLocations;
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

class SetLocationSingleOpened extends MapEvent {
  const SetLocationSingleOpened({required this.isOpened});
  final bool isOpened;
}

class MapCameraMovedEvent extends MapEvent {
  const MapCameraMovedEvent(this.lat, this.long, this.zoom);
  final double lat;
  final double long;
  final double zoom;
}

class SetUserLocationEvent extends MapEvent {
  const SetUserLocationEvent({required this.lat, required this.long});
  final double lat;
  final double long;
}



class GeAllLocationsFromRemoteEvent extends MapEvent {
  const GeAllLocationsFromRemoteEvent();
}

class GetLocationsFromLocal extends MapEvent {
  final bool includeFuels;

  const GetLocationsFromLocal({ this.includeFuels = true});
}

class LocationsFiltered extends MapEvent {
  final List<int> connectorTypes;
  final List<int> powerTypes;
  final List<String> locationStatuses;
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;

  const LocationsFiltered({
    required this.connectorTypes,
    required this.powerTypes,
    required this.locationStatuses,
    required this.otherFuelTypes,
    required this.petrolTypes,
  });
}

class LocationsFilteredByFuelTypes extends MapEvent {
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;

  const LocationsFilteredByFuelTypes({
    required this.petrolTypes,
    required this.otherFuelTypes,
  });
}

class FuelLocationsFilteredByWorkingModes extends MapEvent {
  final List<String> workingModes;

  const FuelLocationsFilteredByWorkingModes({
    required this.workingModes,
  });
}

class LocationsFilteredByFacilities extends MapEvent {
  final List<int> facilities;

  const LocationsFilteredByFacilities({
    required this.facilities,
  });
}

class SetVendorForMapEvent extends MapEvent {
  final int vendor;

  const SetVendorForMapEvent({
    required this.vendor,
  });
}

class GetFilteredChargeLocations extends MapEvent {
  const GetFilteredChargeLocations();
}

class GetFilteredFuelLocations extends MapEvent {
  const GetFilteredFuelLocations();
}

class GetFilteredLocations extends MapEvent {
  const GetFilteredLocations();
}

class GetOnlyChargersEvent extends MapEvent{
  const GetOnlyChargersEvent();
}

class GetOnlyFuelsEvent extends MapEvent{
  const GetOnlyFuelsEvent();
}
