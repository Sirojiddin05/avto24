part of 'filter_bloc.dart';

class FilterState extends Equatable {
  const FilterState({
    this.otherFuelTypes = const [],
    this.petrolTypes = const [],
    this.temporaryPetrolTypes = const [],
    this.connectorTypes = const [],
    this.temporaryConnectorTypes = const [],
    this.powerTypes = const [],
    this.temporaryPowerTypes = const [],
    this.statuses = const [],
    this.page = 0,
    this.secondPageType = 0,
  });

  final List<int> temporaryConnectorTypes;
  final List<int> connectorTypes;
  final List<int> temporaryPowerTypes;
  final List<int> powerTypes;
  final List<String> statuses;
  final List<String> temporaryPetrolTypes;
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;
  final int page;
  final int secondPageType;

  FilterState copyWith({
    List<int>? temporaryConnectorTypes,
    List<int>? connectorTypes,
    List<int>? temporaryPowerTypes,
    List<int>? powerTypes,
    List<String>? statuses,
    List<String>? temporaryPetrolTypes,
    List<String>? petrolTypes,
    List<String>? otherFuelTypes,
    int? page,
    int? secondPageType,
  }) {
    return FilterState(
      temporaryConnectorTypes: temporaryConnectorTypes ?? this.temporaryConnectorTypes,
      connectorTypes: connectorTypes ?? this.connectorTypes,
      temporaryPowerTypes: temporaryPowerTypes ?? this.temporaryPowerTypes,
      powerTypes: powerTypes ?? this.powerTypes,
      statuses: statuses ?? this.statuses,
      temporaryPetrolTypes: temporaryPetrolTypes ?? this.temporaryPetrolTypes,
      petrolTypes: petrolTypes ?? this.petrolTypes,
      otherFuelTypes: otherFuelTypes ?? this.otherFuelTypes,
      page: page ?? this.page,
      secondPageType: secondPageType ?? this.secondPageType,
    );
  }

  bool get isFilterActive{
    final isActive = powerTypes.isNotEmpty ||
        connectorTypes.isNotEmpty ||
        statuses.isNotEmpty ||
        petrolTypes.isNotEmpty;
    if(isActive){
      return isActive;
    }
    final otherFuelTypes = this.otherFuelTypes;
    if(otherFuelTypes.length==1&&this.otherFuelTypes.contains(OtherFuelTypes.chargingStations.key)){
      return false;
    }
    return otherFuelTypes.isNotEmpty;
  }

  @override
  List<Object> get props => [
        temporaryConnectorTypes,
        connectorTypes,
        temporaryPowerTypes,
        powerTypes,
        statuses,
        temporaryPetrolTypes,
        petrolTypes,
        otherFuelTypes,
        page,
        secondPageType,
      ];
}
