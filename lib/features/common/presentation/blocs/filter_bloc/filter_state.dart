part of 'filter_bloc.dart';

class FilterState extends Equatable {
  const FilterState({
    this.integrated = false,
    this.connectorTypes = const [],
    this.powerTypes = const [],
    this.statuses = const [],
    this.allVendors = const [],
    this.vendors = const [],
    this.temporaryVendors = const [],
    this.selectedOtherFuelTypes = const [],
    this.selectedGasolineTypes = const [],
    this.page = 0,
    this.secondPageType = 0,
  });

  final List<int> connectorTypes;
  final List<int> powerTypes;
  final List<String> statuses;
  final List<IdNameEntity> allVendors;
  final List<IdNameEntity> vendors;
  final List<IdNameEntity> temporaryVendors;
  final List<String> selectedGasolineTypes;
  final List<String> selectedOtherFuelTypes;
  final bool integrated;
  final int page;
  final int secondPageType;

  FilterState copyWith({
    bool? integrated,
    List<int>? connectorTypes,
    List<int>? powerTypes,
    List<String>? statuses,
    List<IdNameEntity>? vendors,
    List<IdNameEntity>? allVendors,
    List<IdNameEntity>? temporaryVendors,
    List<String>? selectedGasolineTypes,
    List<String>? selectedOtherFuelTypes,
    int? page,
    int? secondPageType,
  }) {
    return FilterState(
      integrated: integrated ?? this.integrated,
      connectorTypes: connectorTypes ?? this.connectorTypes,
      powerTypes: powerTypes ?? this.powerTypes,
      statuses: statuses ?? this.statuses,
      allVendors: allVendors ?? this.allVendors,
      vendors: vendors ?? this.vendors,
      temporaryVendors: temporaryVendors ?? this.temporaryVendors,
      selectedGasolineTypes: selectedGasolineTypes ?? this.selectedGasolineTypes,
      selectedOtherFuelTypes: selectedOtherFuelTypes ?? this.selectedOtherFuelTypes,
      page: page ?? this.page,
      secondPageType: secondPageType ?? this.secondPageType,
    );
  }

  @override
  List<Object> get props => [
        integrated,
        connectorTypes,
        powerTypes,
        statuses,
        vendors,
        temporaryVendors,
        page,
        allVendors,
        selectedGasolineTypes,
        selectedOtherFuelTypes,
        secondPageType,
      ];
}
