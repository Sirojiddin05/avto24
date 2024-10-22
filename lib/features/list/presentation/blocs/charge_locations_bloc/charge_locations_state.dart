part of 'charge_locations_bloc.dart';

class LocationsState extends Equatable {
  const LocationsState({
    this.locations = const [],
    this.getChargeLocationsStatus = FormzSubmissionStatus.initial,
    this.singleChargeLocation = const ChargeLocationEntity(),
    this.getSingleChargeLocationStatus = FormzSubmissionStatus.initial,
    this.next = '',
    this.fetchMore = false,
    this.searchPattern = '',
    this.selectedConnectorTypes = const [],
    this.selectedPowerTypes = const [],
    this.selectedOtherFuelTypes = const [],
    this.selectedPetrolTypes = const [],
    this.zoom = -1,
    this.latitude = -1,
    this.longitude = -1,
    this.isFavourite = false,
    this.selectedStatuses = const [],
    this.radius = -1,
  });

  final List<LocationEntity> locations;
  final FormzSubmissionStatus getChargeLocationsStatus;
  final ChargeLocationEntity singleChargeLocation;
  final FormzSubmissionStatus getSingleChargeLocationStatus;
  final String next;
  final bool fetchMore;
  final String searchPattern;
  final List<int> selectedPowerTypes;
  final List<int> selectedConnectorTypes;
  final List<String> selectedStatuses;
  final List<String> selectedPetrolTypes;
  final List<String> selectedOtherFuelTypes;
  final double zoom;
  final int radius;
  final double latitude;
  final double longitude;
  final bool isFavourite;

  LocationsState copyWith({
    List<LocationEntity>? locations,
    FormzSubmissionStatus? getChargeLocationsStatus,
    ChargeLocationEntity? singleChargeLocation,
    FormzSubmissionStatus? getSingleChargeLocationStatus,
    String? next,
    bool? fetchMore,
    String? searchPattern,
    List<int>? selectedPowerTypes,
    List<int>? selectedConnectorTypes,
    List<String>? selectedStatuses,
    List<String>? selectedPetrolTypes,
    List<String>? selectedOtherFuelTypes,
    double? zoom,
    double? latitude,
    double? longitude,
    bool? isFavourite,
    int? radius,
  }) {
    return LocationsState(
      locations: locations ?? this.locations,
      getChargeLocationsStatus: getChargeLocationsStatus ?? this.getChargeLocationsStatus,
      singleChargeLocation: singleChargeLocation ?? this.singleChargeLocation,
      getSingleChargeLocationStatus: getSingleChargeLocationStatus ?? this.getSingleChargeLocationStatus,
      next: next ?? this.next,
      fetchMore: fetchMore ?? this.fetchMore,
      searchPattern: searchPattern ?? this.searchPattern,
      selectedPowerTypes: selectedPowerTypes ?? this.selectedPowerTypes,
      selectedConnectorTypes: selectedConnectorTypes ?? this.selectedConnectorTypes,
      selectedStatuses: selectedStatuses ?? this.selectedStatuses,
      selectedOtherFuelTypes: selectedOtherFuelTypes ?? this.selectedOtherFuelTypes,
      selectedPetrolTypes: selectedPetrolTypes ?? this.selectedPetrolTypes,
      zoom: zoom ?? this.zoom,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isFavourite: isFavourite ?? this.isFavourite,
      radius: radius ?? this.radius,
    );
  }

  @override
  List<Object> get props => [
        locations,
        getChargeLocationsStatus,
        singleChargeLocation,
        getSingleChargeLocationStatus,
        next,
        fetchMore,
        searchPattern,
        selectedPowerTypes,
        selectedConnectorTypes,
        selectedStatuses,
        selectedPetrolTypes,
        selectedOtherFuelTypes,
        zoom,
        radius,
        latitude,
        longitude,
        isFavourite,
      ];
}
