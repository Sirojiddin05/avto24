part of 'map_locations_bloc.dart';

@immutable
abstract class MapLocationsEvent {
  const MapLocationsEvent();
}

class GeAllLocationsFromRemoteEvent extends MapLocationsEvent {
  const GeAllLocationsFromRemoteEvent();
}

class GetLocationsFromLocal extends MapLocationsEvent {
  final bool includeFuels;

  const GetLocationsFromLocal({ this.includeFuels = true});
}

class LocationsFiltered extends MapLocationsEvent {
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

class LocationsFilteredByFuelTypes extends MapLocationsEvent {
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;

  const LocationsFilteredByFuelTypes({
    required this.petrolTypes,
    required this.otherFuelTypes,
  });
}

class FuelLocationsFilteredByWorkingModes extends MapLocationsEvent {
  final List<String> workingModes;

  const FuelLocationsFilteredByWorkingModes({
    required this.workingModes,
  });
}

class LocationsFilteredByFacilities extends MapLocationsEvent {
  final List<int> facilities;

  const LocationsFilteredByFacilities({
    required this.facilities,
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

class GetFilteredFuelLocations extends MapLocationsEvent {
  const GetFilteredFuelLocations();
}

class GetFilteredLocations extends MapLocationsEvent {
  const GetFilteredLocations();
}
