import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';

part 'filter_event.dart';

part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  FilterBloc()
      : super(
          FilterState(
            connectorTypes: StorageRepository.getList(StorageKeys.filteredConnectors).map((e) => int.parse(e)).toList(),
            temporaryConnectorTypes: StorageRepository.getList(StorageKeys.filteredConnectors).map((e) => int.parse(e)).toList(),
            powerTypes: StorageRepository.getList(StorageKeys.filteredPowerTypes).map((e) => int.parse(e)).toList(),
            temporaryPowerTypes: StorageRepository.getList(StorageKeys.filteredPowerTypes).map((e) => int.parse(e)).toList(),
            otherFuelTypes: StorageRepository.getList(StorageKeys.filteredOtherFuelTypes),
            temporaryOtherFuelTypes: StorageRepository.getList(StorageKeys.filteredOtherFuelTypes),
            petrolTypes: StorageRepository.getList(StorageKeys.filteredPetrolTypes),
            temporaryPetrolTypes: StorageRepository.getList(StorageKeys.filteredPetrolTypes),
          ),
        ) {
    on<SelectTemporaryConnectorTypeEvent>(_selectTemporaryConnectorType);
    on<SelectTemporaryPowerTypeEvent>(_selectTemporaryPowerType);
    on<SelectTemporaryPetrolTypeEvent>(_selectTemporaryPetrolType);
    on<SelectTemporaryOtherFuelTypeEvent>(_selectTemporaryOtherFuelType);
    on<SelectTemporaryStatusesEvent>(_selectTemporaryStatuses);
    on<SetSecondPageType>(_setSecondPageType);
    on<SetPageEvent>(_setPage);
    on<SetFilterEvent>(_setFilter);
    on<FilterClearedEvent>(_filterCleared);
    on<TemporaryStatesClearedEvent>(_clearTemporaryStates);
    on<SynchronizeActualWithTemporary>(_synchronizeState);
    on<SetFuelTypesEvent>(_setFuelTypes);
  }

  Future<void> _setFuelTypes(SetFuelTypesEvent event, Emitter<FilterState> emit) async {
    emit(
      state.copyWith(
        petrolTypes: event.petrolTypes,
        temporaryPetrolTypes: event.petrolTypes,
        otherFuelTypes: event.otherFuelTypes,
        temporaryOtherFuelTypes: event.otherFuelTypes,
      ),
    );
    await StorageRepository.putList(StorageKeys.filteredPetrolTypes, state.petrolTypes);
    await StorageRepository.putList(StorageKeys.filteredOtherFuelTypes, state.otherFuelTypes);
  }

  void _synchronizeState(SynchronizeActualWithTemporary event, Emitter<FilterState> emit) {
    emit(state.copyWith(
      temporaryStatuses: state.statuses,
      temporaryOtherFuelTypes: state.otherFuelTypes,
      temporaryConnectorTypes: state.connectorTypes,
      temporaryPetrolTypes: state.petrolTypes,
      temporaryPowerTypes: state.powerTypes,
      secondPageType: 0,
      page: 0,
    ));
  }

  void _setFilter(SetFilterEvent event, Emitter<FilterState> emit) {
    emit(
      state.copyWith(
        connectorTypes: state.temporaryConnectorTypes,
        powerTypes: state.temporaryPowerTypes,
        otherFuelTypes: state.temporaryOtherFuelTypes,
        petrolTypes: state.temporaryPetrolTypes,
        statuses: state.temporaryStatuses,
      ),
    );
    StorageRepository.putList(StorageKeys.filteredPetrolTypes, state.petrolTypes);
    StorageRepository.putList(StorageKeys.filteredOtherFuelTypes, state.otherFuelTypes);
    StorageRepository.putList(StorageKeys.filteredConnectors, state.connectorTypes.map((e) => e.toString()).toList());
    StorageRepository.putList(StorageKeys.filteredPowerTypes, state.powerTypes.map((e) => e.toString()).toList());
  }

  void _filterCleared(FilterClearedEvent event, Emitter<FilterState> emit) {
    emit(
      state.copyWith(
        powerTypes: [],
        connectorTypes: [],
        petrolTypes: [],
        otherFuelTypes: [],
        statuses: [],
        secondPageType: 0,
        temporaryPowerTypes: [],
        temporaryPetrolTypes: [],
        temporaryConnectorTypes: [],
        temporaryOtherFuelTypes: [],
        temporaryStatuses: [],
      ),
    );
  }

  void _selectTemporaryStatuses(SelectTemporaryStatusesEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(temporaryStatuses: event.statuses));
  }

  void _selectTemporaryConnectorType(SelectTemporaryConnectorTypeEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(temporaryConnectorTypes: event.connectorTypes));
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

  void _selectTemporaryOtherFuelType(SelectTemporaryOtherFuelTypeEvent event, Emitter<FilterState> emit) {
    final otherFuelTypes = [...state.temporaryOtherFuelTypes];
    bool chargersCleared = false;
    if (otherFuelTypes.contains(event.otherFuelKey)) {
      otherFuelTypes.remove(event.otherFuelKey);
      chargersCleared = event.otherFuelKey == OtherFuelTypes.chargingStations.key;
    } else {
      otherFuelTypes.add(event.otherFuelKey);
    }
    emit(state.copyWith(
      temporaryOtherFuelTypes: [
        ...otherFuelTypes,
      ],
      temporaryConnectorTypes: chargersCleared ? [] : null,
      temporaryPowerTypes: chargersCleared ? [] : null,
    ));
  }

  void _setPage(SetPageEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(page: event.page));
  }

  void _clearTemporaryStates(TemporaryStatesClearedEvent event, Emitter<FilterState> emit) {
    emit(state.copyWith(
      temporaryPowerTypes: [],
      temporaryConnectorTypes: [],
      temporaryStatuses: [],
      temporaryPetrolTypes: [],
      temporaryOtherFuelTypes: [],
    ));
  }

  void _setSecondPageType(SetSecondPageType event, Emitter<FilterState> emit) {
    emit(state.copyWith(secondPageType: event.page));
    add(const SetPageEvent(page: 1));
  }
}
