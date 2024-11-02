import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/util/enums/other_fuel_types.dart';

part 'filter_event.dart';

part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  FilterBloc({
    required List<int> defaultSelectedConnectorTypes,
    required List<int> defaultSelectedPowerTypes,
    required List<String> defaultSelectedStatuses,
    required List<String> petrolTypes,
    required List<String> otherFuelTypes,
  }) : super(FilterState(
          statuses: defaultSelectedStatuses,
          connectorTypes: defaultSelectedConnectorTypes,
          temporaryConnectorTypes: defaultSelectedConnectorTypes,
          powerTypes: defaultSelectedPowerTypes,
          temporaryPowerTypes: defaultSelectedPowerTypes,
          otherFuelTypes: otherFuelTypes,
          temporaryPetrolTypes: petrolTypes,
          petrolTypes: petrolTypes,
        )) {
    on<SelectTemporaryConnectorTypeEvent>(_selectTemporaryConnectorType);
    on<SelectTemporaryPowerTypeEvent>(_selectTemporaryPowerType);
    on<SelectChargingTypeEvent>(_selectChargingType);
    on<SelectTemporaryPetrolTypeEvent>(_selectTemporaryPetrolType);
    on<SelectStatusesEvent>(_selectStatuses);
    on<SelectOtherFuelTypeEvent>(_selectOtherFuelType);
    on<ClearFilterEvent>(_clearFilter);
    on<SelectPetrolTypeEvent>(_selectGasolineType);
    on<SetSecondPageType>(_setSecondPageType);
    on<SetPageEvent>(_setPage);
    on<TemporaryStatesClearedEvent>(_temporaryStatesCleared);
  }

  void _temporaryStatesCleared(TemporaryStatesClearedEvent event, Emitter<FilterState> emit) {
    final areChargersIncluded = state.otherFuelTypes.contains(OtherFuelTypes.chargingStations.key);
    emit(
      state.copyWith(
        temporaryConnectorTypes: areChargersIncluded ? state.connectorTypes : [],
        temporaryPetrolTypes: state.petrolTypes,
        temporaryPowerTypes: areChargersIncluded ? state.powerTypes : [],
      ),
    );
  }

  void _selectStatuses(SelectStatusesEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(statuses: event.statuses));
  }

  void _selectTemporaryConnectorType(SelectTemporaryConnectorTypeEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(temporaryConnectorTypes: event.connectorTypes));
  }

  void _selectChargingType(SelectChargingTypeEvent event, Emitter<FilterState> emit) {
    emit(
      state.copyWith(
        connectorTypes: [...state.temporaryConnectorTypes],
        powerTypes: [...state.temporaryPowerTypes],
        page: 0,
      ),
    );
  }

  void _selectTemporaryPowerType(SelectTemporaryPowerTypeEvent event, Emitter<FilterState> emit) {
    final powerTypes = List<int>.from(state.temporaryPowerTypes);
    if (powerTypes.contains(event.powerType)) {
      powerTypes.remove(event.powerType);
    } else {
      powerTypes.add(event.powerType);
    }
    emit(state.copyWith(temporaryPowerTypes: powerTypes));
  }

  void _selectGasolineType(SelectPetrolTypeEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(petrolTypes: [
      ...state.temporaryPetrolTypes,
    ], page: 0));
  }

  void _selectTemporaryPetrolType(SelectTemporaryPetrolTypeEvent event, Emitter<FilterState> emit) {
    final gasolineTypes = [...state.temporaryPetrolTypes];
    if (gasolineTypes.contains(event.gasolineKey)) {
      gasolineTypes.remove(event.gasolineKey);
    } else {
      gasolineTypes.add(event.gasolineKey);
    }
    emit(
      state.copyWith(
        temporaryPetrolTypes: [...gasolineTypes],
      ),
    );
  }

  void _selectOtherFuelType(SelectOtherFuelTypeEvent event, Emitter<FilterState> emit) {
    final otherFuelTypes = [...state.otherFuelTypes];
    if (otherFuelTypes.contains(event.otherFuelKey)) {
      otherFuelTypes.remove(event.otherFuelKey);
    } else {
      otherFuelTypes.add(event.otherFuelKey);
    }
    emit(state.copyWith(otherFuelTypes: [...otherFuelTypes]));
  }

  void _setPage(SetPageEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(page: event.page));
  }

  void _clearFilter(ClearFilterEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(
      temporaryPowerTypes: [],
      temporaryConnectorTypes: [],
      statuses: [],
      temporaryPetrolTypes: [],
      otherFuelTypes: [],
      petrolTypes: [],
      powerTypes: [],
      connectorTypes: [],
    ));
  }

  void _setSecondPageType(SetSecondPageType event, Emitter<FilterState> emit) {
    emit(state.copyWith(secondPageType: event.page));
    add(const SetPageEvent(page: 1));
  }
}
