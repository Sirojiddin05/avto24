part of 'map_locations_bloc.dart';

class MapLocationsState extends Equatable {
  const MapLocationsState({
    this.chargeLocations = const [],
    this.fuelLocations = const [],
    this.getChargeLocationsStatus = FormzSubmissionStatus.initial,
    this.getLocationsFromRemoteStatus = FormzSubmissionStatus.initial,
    this.selectedPowerTypes = const [],
    this.selectedConnectorTypes = const [],
    this.selectedFacilities = const [],
    this.selectedStatuses = const [],
    this.selectedPetrolTypes = const [],
    this.selectedOtherFuelTypes = const [],
    this.selectedWorkingModes = const [],
    this.filteredChargeLocationIds = const [],
    this.filteredFuelLocationIds = const [],
  });

  final List<ChargeLocationEntity> chargeLocations;
  final List<FuelLocationEntity> fuelLocations;
  final FormzSubmissionStatus getChargeLocationsStatus;
  final FormzSubmissionStatus getLocationsFromRemoteStatus;
  final List<int> selectedPowerTypes;
  final List<int> selectedConnectorTypes;
  final List<String> selectedStatuses;
  final List<String> selectedPetrolTypes;
  final List<String> selectedOtherFuelTypes;
  final List<String> selectedWorkingModes;
  final List<int> selectedFacilities;
  final List<int> filteredChargeLocationIds;
  final List<int> filteredFuelLocationIds;

  MapLocationsState copyWith({
    List<ChargeLocationEntity>? chargeLocations,
    List<FuelLocationEntity>? fuelLocations,
    FormzSubmissionStatus? getLocationsStatus,
    FormzSubmissionStatus? getLocationsFromRemoteStatus,
    List<int>? selectedFacilities,
    List<int>? selectedPowerTypes,
    List<int>? selectedConnectorTypes,
    List<IdNameEntity>? selectedVendors,
    List<String>? selectedStatuses,
    List<String>? selectedPetrolTypes,
    List<String>? selectedOtherFuelTypes,
    List<String>? selectedWorkingModes,
    bool? integrated,
    List<int>? filteredChargeLocationIds,
    List<int>? filteredFuelLocationIds,
    LatLngBounds? visibleBounds,
  }) {
    return MapLocationsState(
      chargeLocations: chargeLocations ?? this.chargeLocations,
      fuelLocations: fuelLocations ?? this.fuelLocations,
      getChargeLocationsStatus: getLocationsStatus ?? this.getChargeLocationsStatus,
      getLocationsFromRemoteStatus: getLocationsFromRemoteStatus ?? this.getLocationsFromRemoteStatus,
      selectedFacilities: selectedFacilities ?? this.selectedFacilities,
      selectedPowerTypes: selectedPowerTypes ?? this.selectedPowerTypes,
      selectedConnectorTypes: selectedConnectorTypes ?? this.selectedConnectorTypes,
      selectedStatuses: selectedStatuses ?? this.selectedStatuses,
      selectedOtherFuelTypes: selectedOtherFuelTypes ?? this.selectedOtherFuelTypes,
      selectedPetrolTypes: selectedPetrolTypes ?? this.selectedPetrolTypes,
      selectedWorkingModes: selectedWorkingModes ?? this.selectedWorkingModes,
      filteredChargeLocationIds: filteredChargeLocationIds ?? this.filteredChargeLocationIds,
      filteredFuelLocationIds: filteredFuelLocationIds ?? this.filteredFuelLocationIds,
    );
  }

  @override
  List<Object> get props => [
        chargeLocations,
        fuelLocations,
        getChargeLocationsStatus,
        getLocationsFromRemoteStatus,
        selectedPowerTypes,
        selectedConnectorTypes,
        selectedFacilities,
        selectedStatuses,
        selectedPetrolTypes,
        selectedOtherFuelTypes,
        selectedWorkingModes,
        filteredChargeLocationIds,
        filteredFuelLocationIds,
      ];
}
