part of 'map_locations_bloc.dart';

class MapLocationsState extends Equatable {
  const MapLocationsState({
    this.chargeLocations = const [],
    this.fuelLocations = const [],
    this.getChargeLocationsStatus = FormzSubmissionStatus.initial,
    this.getLocationsFromRemoteStatus = FormzSubmissionStatus.initial,
    this.selectedPowerTypes = const [],
    this.selectedConnectorTypes = const [],
    this.selectedVendors = const [],
    this.selectedStatuses = const [],
    this.visibleBounds,
    this.integrated = false,
    this.filteredChargeLocationIds = const [],
    this.filteredFuelLocationIds = const [],
  });

  final List<ChargeLocationEntity> chargeLocations;
  final List<FuelLocationEntity> fuelLocations;
  final FormzSubmissionStatus getChargeLocationsStatus;
  final FormzSubmissionStatus getLocationsFromRemoteStatus;
  final List<int> selectedPowerTypes;
  final List<int> selectedConnectorTypes;
  final LatLngBounds? visibleBounds;
  final List<IdNameEntity> selectedVendors;
  final List<String> selectedStatuses;
  final bool integrated;
  final List<int> filteredChargeLocationIds;
  final List<int> filteredFuelLocationIds;

  MapLocationsState copyWith({
    List<ChargeLocationEntity>? chargeLocations,
    List<FuelLocationEntity>? fuelLocations,
    FormzSubmissionStatus? getChargeLocationsStatus,
    FormzSubmissionStatus? getLocationsFromRemoteStatus,
    List<int>? selectedPowerTypes,
    List<int>? selectedConnectorTypes,
    List<IdNameEntity>? selectedVendors,
    List<String>? selectedStatuses,
    bool? integrated,
    double? northEastLatitude,
    double? northEastLongitude,
    double? southWestLatitude,
    double? southWestLongitude,
    List<int>? filteredChargeLocationIds,
    List<int>? filteredFuelLocationIds,
    LatLngBounds? visibleBounds,
  }) {
    return MapLocationsState(
      chargeLocations: chargeLocations ?? this.chargeLocations,
      fuelLocations: fuelLocations ?? this.fuelLocations,
      getChargeLocationsStatus: getChargeLocationsStatus ?? this.getChargeLocationsStatus,
      getLocationsFromRemoteStatus: getLocationsFromRemoteStatus ?? this.getLocationsFromRemoteStatus,
      selectedPowerTypes: selectedPowerTypes ?? this.selectedPowerTypes,
      selectedConnectorTypes: selectedConnectorTypes ?? this.selectedConnectorTypes,
      integrated: integrated ?? this.integrated,
      selectedStatuses: selectedStatuses ?? this.selectedStatuses,
      selectedVendors: selectedVendors ?? this.selectedVendors,
      filteredChargeLocationIds: filteredChargeLocationIds ?? this.filteredChargeLocationIds,
      filteredFuelLocationIds: filteredFuelLocationIds ?? this.filteredFuelLocationIds,
      visibleBounds: visibleBounds ?? this.visibleBounds,
    );
  }

  @override
  List<Object> get props => [
        chargeLocations,
        fuelLocations,
        getChargeLocationsStatus,
        selectedPowerTypes,
        selectedConnectorTypes,
        selectedVendors,
        selectedStatuses,
        integrated,
        getChargeLocationsStatus,
        getLocationsFromRemoteStatus,
        filteredChargeLocationIds,
        filteredFuelLocationIds,
      ];
}
