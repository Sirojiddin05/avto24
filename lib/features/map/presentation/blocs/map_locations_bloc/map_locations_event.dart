part of 'map_locations_bloc.dart';

@immutable
abstract class MapLocationsEvent {
  const MapLocationsEvent();
}

class GeAllLocationsFromRemoteEvent extends MapLocationsEvent {
  const GeAllLocationsFromRemoteEvent();
}

class GetLocationsFromLocal extends MapLocationsEvent {}

class ChargeLocationsFilteredEvent extends MapLocationsEvent {
  final List<int> connectorTypes;
  final List<int> powerTypes;
  final List<IdNameEntity> vendors;
  final List<String> locationStatuses;
  final bool integrated;

  const ChargeLocationsFilteredEvent({
    required this.connectorTypes,
    required this.powerTypes,
    required this.vendors,
    required this.locationStatuses,
    required this.integrated,
  });
}

class SetVendorForMapLocationsEvent extends MapLocationsEvent {
  final int vendor;

  const SetVendorForMapLocationsEvent({
    required this.vendor,
  });
}

class GetFilteredChargeLocations extends MapLocationsEvent {
  const GetFilteredChargeLocations();
}

class VisibleRegionsChangedEvent extends MapLocationsEvent {
  final LatLngBounds visibleRegion;
  const VisibleRegionsChangedEvent({
    required this.visibleRegion,
  });
}
