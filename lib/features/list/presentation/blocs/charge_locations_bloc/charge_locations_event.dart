part of 'charge_locations_bloc.dart';

abstract class LocationsEvent {
  const LocationsEvent();
}

class GetLocationsEvent extends LocationsEvent {
  const GetLocationsEvent();
}

class GetMoreLocationsEvent extends LocationsEvent {
  const GetMoreLocationsEvent();
}

class GetSingleChargeLocationEvent extends LocationsEvent {
  final int id;

  const GetSingleChargeLocationEvent(this.id);
}

class SetSearchPatternEvent extends LocationsEvent {
  final String pattern;

  const SetSearchPatternEvent(this.pattern);
}

class FilterSetEvent extends LocationsEvent {
  final List<int> connectorTypes;
  final List<int> powerTypes;
  final List<String> locationStatuses;
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;

  const FilterSetEvent({
    required this.connectorTypes,
    required this.powerTypes,
    required this.locationStatuses,
    required this.petrolTypes,
    required this.otherFuelTypes,
  });
}

class ChangeSavedStateOfLocation extends LocationsEvent {
  final LocationEntity location;

  const ChangeSavedStateOfLocation({required this.location});
}

class SetFavouriteEvent extends LocationsEvent {
  final bool isFavourite;

  const SetFavouriteEvent({required this.isFavourite});
}

class SetSingleVendorEvent extends LocationsEvent {
  final int vendor;

  const SetSingleVendorEvent({required this.vendor});
}
