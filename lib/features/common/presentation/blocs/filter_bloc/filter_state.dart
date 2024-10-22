part of 'filter_bloc.dart';

class FilterState extends Equatable {
  const FilterState({
    this.temporaryConnectorTypes = const [],
    this.connectorTypes = const [],
    this.temporaryPowerTypes = const [],
    this.powerTypes = const [],
    this.statuses = const [],
    this.otherFuelTypes = const [],
    this.petrolTypes = const [],
    this.temporaryGasolineTypes = const [],
    this.page = 0,
    this.secondPageType = 0,
  });

  final List<int> temporaryConnectorTypes;
  final List<int> connectorTypes;
  final List<int> temporaryPowerTypes;
  final List<int> powerTypes;
  final List<String> statuses;
  final List<String> temporaryGasolineTypes;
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
    List<String>? temporaryGasolineTypes,
    List<String>? gasolineTypes,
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
      temporaryGasolineTypes: temporaryGasolineTypes ?? this.temporaryGasolineTypes,
      petrolTypes: gasolineTypes ?? this.petrolTypes,
      otherFuelTypes: otherFuelTypes ?? this.otherFuelTypes,
      page: page ?? this.page,
      secondPageType: secondPageType ?? this.secondPageType,
    );
  }

  @override
  List<Object> get props => [
        temporaryConnectorTypes,
        connectorTypes,
        temporaryPowerTypes,
        powerTypes,
        statuses,
        temporaryGasolineTypes,
        petrolTypes,
        otherFuelTypes,
        page,
        secondPageType,
      ];
}
