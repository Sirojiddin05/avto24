part of 'map_bloc.dart';

class MapState extends Equatable {
  const MapState({
    this.userCurrentLat = 0,
    this.userCurrentLong = 0,
    this.hasLuminosity = false,
    this.isMapInitialized = false,
    this.locationSingleOpened = false,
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

  final double userCurrentLat;
  final double userCurrentLong;
  final bool hasLuminosity;
  final bool isMapInitialized;
  final bool locationSingleOpened;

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

  MapState copyWith({
    bool? hasLuminosity,
    bool? isMapInitialized,
    bool? locationSingleOpened,
    double? userCurrentLat,
    double? userCurrentLong,
    FormzSubmissionStatus? getLocationsStatus,
    FormzSubmissionStatus? getLocationsFromRemoteStatus,
    List<int>? selectedFacilities,
    List<int>? selectedPowerTypes,
    List<int>? selectedConnectorTypes,
    List<String>? selectedStatuses,
    List<String>? selectedPetrolTypes,
    List<String>? selectedOtherFuelTypes,
    List<String>? selectedWorkingModes,
    List<int>? filteredChargeLocationIds,
    List<int>? filteredFuelLocationIds,
  }) {
    return MapState(
      userCurrentLat: userCurrentLat ?? this.userCurrentLat,
      userCurrentLong: userCurrentLong ?? this.userCurrentLong,
      hasLuminosity: hasLuminosity ?? this.hasLuminosity,
      isMapInitialized: isMapInitialized ?? this.isMapInitialized,
      locationSingleOpened: locationSingleOpened ?? this.locationSingleOpened,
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

  bool get isFilterActive{
    final isActive = selectedPowerTypes.isNotEmpty ||
        selectedConnectorTypes.isNotEmpty ||
        selectedStatuses.isNotEmpty ||
        selectedPetrolTypes.isNotEmpty;
    if(isActive){
      return isActive;
    }
    if(selectedOtherFuelTypes.length==1&&selectedOtherFuelTypes.contains(OtherFuelTypes.chargingStations.key)){
      return false;
    }
    return selectedOtherFuelTypes.isNotEmpty;
  }

  @override
  List<Object?> get props => [
        userCurrentLat,
        userCurrentLong,
        hasLuminosity,
        isMapInitialized,
        locationSingleOpened,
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
