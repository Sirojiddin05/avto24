part of 'filter_bloc.dart';

class FilterState extends Equatable {
  const FilterState({
    this.otherFuelTypes = const [],
    this.petrolTypes = const [],
    this.temporaryPetrolTypes = const [],
    this.connectorTypes = const [],
    this.temporaryConnectorTypes = const [],
    this.temporaryOtherFuelTypes = const [],
    this.powerTypes = const [],
    this.temporaryPowerTypes = const [],
    this.temporaryStatuses = const [],
    this.statuses = const [],
    this.page = 0,
    this.secondPageType = 0,
  });

  final List<int> temporaryConnectorTypes;
  final List<int> temporaryPowerTypes;
  final List<String> temporaryPetrolTypes;
  final List<String> temporaryOtherFuelTypes;
  final List<String> temporaryStatuses;
  final List<int> connectorTypes;
  final List<int> powerTypes;
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;
  final List<String> statuses;
  final int page;
  final int secondPageType;

  FilterState copyWith({
    List<int>? temporaryConnectorTypes,
    List<int>? connectorTypes,
    List<int>? temporaryPowerTypes,
    List<int>? powerTypes,
    List<String>? statuses,
    List<String>? temporaryPetrolTypes,
    List<String>? temporaryOtherFuelTypes,
    List<String>? temporaryStatuses,
    List<String>? petrolTypes,
    List<String>? otherFuelTypes,
    int? page,
    int? secondPageType,
  }) {
    return FilterState(
      temporaryConnectorTypes: temporaryConnectorTypes ?? this.temporaryConnectorTypes,
      temporaryPowerTypes: temporaryPowerTypes ?? this.temporaryPowerTypes,
      temporaryPetrolTypes: temporaryPetrolTypes ?? this.temporaryPetrolTypes,
      temporaryOtherFuelTypes: temporaryOtherFuelTypes ?? this.temporaryOtherFuelTypes,
      temporaryStatuses: temporaryStatuses ?? this.temporaryStatuses,
      connectorTypes: connectorTypes ?? this.connectorTypes,
      powerTypes: powerTypes ?? this.powerTypes,
      petrolTypes: petrolTypes ?? this.petrolTypes,
      otherFuelTypes: otherFuelTypes ?? this.otherFuelTypes,
      statuses: statuses ?? this.statuses,
      page: page ?? this.page,
      secondPageType: secondPageType ?? this.secondPageType,
    );
  }

  bool get isFilterActive {
    return powerTypes.isNotEmpty || connectorTypes.isNotEmpty || statuses.isNotEmpty || petrolTypes.isNotEmpty || otherFuelTypes.isNotEmpty;
  }

  bool get isTemporaryFilterActive {
    return temporaryStatuses.isNotEmpty || temporaryPetrolTypes.isNotEmpty || temporaryOtherFuelTypes.isNotEmpty;
  }

  @override
  List<Object> get props => [
        temporaryConnectorTypes,
        temporaryPowerTypes,
        temporaryPetrolTypes,
        temporaryOtherFuelTypes,
        temporaryStatuses,
        connectorTypes,
        powerTypes,
        petrolTypes,
        otherFuelTypes,
        statuses,
        page,
        secondPageType,
      ];
}
