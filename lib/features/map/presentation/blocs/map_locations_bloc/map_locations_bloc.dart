import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/core/util/enums/connector_status.dart';
import 'package:i_watt_app/core/util/enums/other_fuel_types.dart';
import 'package:i_watt_app/core/util/enums/working_mode_enum.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_list_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/get_fuel_locations_from_local_params.dart';
import 'package:i_watt_app/features/map/domain/entities/get_locations_from_local_params.dart';
import 'package:i_watt_app/features/map/domain/entities/get_map_fuel_locations_params.dart';
import 'package:i_watt_app/features/map/domain/usecases/check_if_locations_db_updated.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_fuel_locations_from_local%20_source_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_fuel_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_locations_from_local_source_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_map_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/save_fuel_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/save_location_list_usecase.dart';
import 'package:i_watt_app/features/map/presentation/widgets/charge_location_pin_widget.dart';
import 'package:i_watt_app/features/map/presentation/widgets/fuel_location_collection_pin.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:rxdart/rxdart.dart';

part 'map_locations_event.dart';

part 'map_locations_state.dart';

class MapLocationsBloc extends Bloc<MapLocationsEvent, MapLocationsState> {
  final GetChargeLocationsFromLocalSourceUseCase getChargeLocationsFromLocal;
  final GetMapChargeLocationsUseCase getChargeLocations;
  final GetFuelLocationsUseCase getFuelLocations;
  final GetFuelLocationsFromLocalSourceUseCase getFuelLocationsFromLocal;
  final SaveChargeLocationListUseCase saveChargeLocations;
  final SaveFuelLocationListUseCase saveFuelLocationList;
  final CheckIfLocationsDbUpdatedUseCase checkIfLocationsDbUpdatedUseCase;
  final BuildContext context;

  MapLocationsBloc(
    this.getChargeLocationsFromLocal,
    this.getChargeLocations,
    this.getFuelLocations,
    this.getFuelLocationsFromLocal,
    this.saveChargeLocations,
    this.saveFuelLocationList,
    this.checkIfLocationsDbUpdatedUseCase,
    this.context,
  ) : super(const MapLocationsState()) {
    on<GetLocationsFromLocal>(_getLocationsFromLocal);
    add(const GetLocationsFromLocal());
    on<GeAllLocationsFromRemoteEvent>(_getAllLocationsFromRemote,
        transformer: debounceRestartable());
    on<LocationsFiltered>(_setFilterForMapLocations);
    on<LocationsFilteredByFacilities>(_locationsFilteredByFacilities);
    on<FuelLocationsFilteredByWorkingModes>(
        _fuelLocationsFilteredByWorkingModes);
    on<LocationsFilteredByFuelTypes>(_locationsFilteredByFuelTypes);
    on<GetFilteredChargeLocations>(_getFilteredChargeLocations);
    on<GetFilteredFuelLocations>(_getFilteredFuelLocations);
    on<GetFilteredLocations>(_getFilteredLocations);
    add(const GeAllLocationsFromRemoteEvent());
  }

  void _getAllLocationsFromRemote(GeAllLocationsFromRemoteEvent event,
      Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(
        getLocationsFromRemoteStatus: FormzSubmissionStatus.inProgress));
    final chargersResult = getChargeLocations.call(const GetLocationParamEntity());
    final fuelsResult = getFuelLocations.call(const GetFuelLocationsParams());
    final results = await Future.wait([chargersResult, fuelsResult]);
    if (results[0].isRight && results[1].isRight) {
      final chargers = <ChargeLocationEntity>[
        ...(results[0].right as List<ChargeLocationEntity>)
      ];
      final fuels = <FuelLocationEntity>[
        ...(results[1].right as List<FuelLocationEntity>)
      ];
      final count =
      chargers.length > fuels.length ? chargers.length : fuels.length;
      for (int i = 0; i < count; i++) {
        if (i < chargers.length) {
          final appearance = await _getChargerAppearance(chargers[i]);
          chargers[i] = chargers[i]
              .copyWith(locationAppearance: base64Encode(appearance));
        }
        if (i < fuels.length) {
          final fuelList = getFuelList(fuels[i].fuels);
          if (fuelList.isEmpty) {
            continue;
          }
          final appearance =
          await _getFuelAppearance(fuels[i].isOpenNow, fuelList);
          fuels[i] =
              fuels[i].copyWith(locationAppearance: base64Encode(appearance));
        }
      }
      final chargerSave = _saveChargeLocations(chargers);
      final fuelSave = _saveFuelLocations(fuels);
      final saved = await Future.wait([chargerSave, fuelSave]);
      if (saved[0] && saved[1]) {
        await StorageRepository.putBool(
            key: StorageKeys.areLocationsFetched, value: true);
        add(const GetLocationsFromLocal());
        emit(
          state.copyWith(
              getLocationsFromRemoteStatus: FormzSubmissionStatus.success),
        );
      } else {
        await StorageRepository.putBool(
            key: StorageKeys.areLocationsFetched, value: false);
      }
    } else {
      emit(state.copyWith(
          getLocationsFromRemoteStatus: FormzSubmissionStatus.failure));
    }
  }

  void _fuelLocationsFilteredByWorkingModes(
      FuelLocationsFilteredByWorkingModes event,
      Emitter<MapLocationsState> emit) {
    emit(state.copyWith(selectedWorkingModes: event.workingModes));
    add(const GetFilteredFuelLocations());
  }

  void _locationsFilteredByFuelTypes(
      LocationsFilteredByFuelTypes event, Emitter<MapLocationsState> emit) {
    emit(state.copyWith(
      selectedPetrolTypes: event.petrolTypes,
      selectedOtherFuelTypes: event.otherFuelTypes,
    ));
    add(const GetFilteredFuelLocations());
  }

  void _locationsFilteredByFacilities(
      LocationsFilteredByFacilities event, Emitter<MapLocationsState> emit) {
    emit(state.copyWith(selectedFacilities: event.facilities));
    add(const GetFilteredFuelLocations());
  }

  void _getLocationsFromLocal(
      GetLocationsFromLocal event, Emitter<MapLocationsState> emit) async {
    final List<Future<Either>> results = [];
    final chargersResult = getChargeLocationsFromLocal.call(
      GetChargeLocationsFromLocalSourceParams(
        locationIds: state.filteredChargeLocationIds,
      ),
    );
    final fuelsResult = getFuelLocationsFromLocal.call(
      GetFuelLocationsFromLocalParams(
        locationIds: state.filteredFuelLocationIds,
      ),
    );
    final result = await Future.wait([chargersResult, fuelsResult]);
    if (result[0].isRight && result[1].isRight) {
      final chargers = (result[0].right as List<ChargeLocationEntity>);
      final fuels = (result[1].right as List<FuelLocationEntity>);
      emit(
        state.copyWith(
          getLocationsStatus: FormzSubmissionStatus.success,
          chargeLocations: [...chargers],
          fuelLocations: [...fuels],
        ),
      );
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getFilteredLocations(
      GetFilteredLocations event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.inProgress));
    final chargerResult = getChargeLocations.call(GetLocationParamEntity(
      connectorType: state.selectedConnectorTypes,
      powerType: state.selectedPowerTypes,
      locationStatuses: state.selectedStatuses,
    ));
    final fuelResult = getFuelLocations.call(GetFuelLocationsParams(
      locationStatuses: state.selectedStatuses,
      petrolTypes: state.selectedPetrolTypes,
      otherFuelTypes: state.selectedOtherFuelTypes,
      isOpen_24_7:
      state.selectedWorkingModes.contains(WorkingModeEnum.open_24_7.key),
      isOpenNow: state.selectedWorkingModes.contains(WorkingModeEnum.open.key),
      facilities: state.selectedFacilities,
    ));
    final results = await Future.wait([chargerResult, fuelResult]);
    if (results[0].isRight && results[1].isRight) {
      final chargers = <ChargeLocationEntity>[
        ...(results[0].right as List<ChargeLocationEntity>)
      ];
      final fuels = <FuelLocationEntity>[
        ...(results[1].right as List<FuelLocationEntity>)
      ];
      emit(state.copyWith(
        filteredChargeLocationIds: List<int>.generate(
          results[0].right.length,
          (index) => chargers[index].id,
        ),
        filteredFuelLocationIds: List<int>.generate(
          results[1].right.length,
          (index) => fuels[index].id,
        ),
      ));
      add(const GetLocationsFromLocal());
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getFilteredChargeLocations(
      GetFilteredChargeLocations event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.inProgress));
    final result = await getChargeLocations.call(GetLocationParamEntity(
      connectorType: state.selectedConnectorTypes,
      powerType: state.selectedPowerTypes,
      locationStatuses: state.selectedStatuses,
    ));
    if (result.isRight) {
      emit(
        state.copyWith(
          filteredChargeLocationIds: List<int>.generate(
            result.right.length,
            (index) => result.right[index].id,
          ),
        ),
      );
      final first = state.selectedOtherFuelTypes
          .contains(OtherFuelTypes.chargingStations.key);
      final second = state.selectedOtherFuelTypes.length > 1 &&
          state.selectedPetrolTypes.isNotEmpty;
      final needToIncludeFuels = !(first && second);
      add(GetLocationsFromLocal(includeFuels: needToIncludeFuels));
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getFilteredFuelLocations(
      GetFilteredFuelLocations event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.inProgress));
    final result = await getFuelLocations.call(GetFuelLocationsParams(
      locationStatuses: state.selectedStatuses,
      petrolTypes: state.selectedPetrolTypes,
      otherFuelTypes: state.selectedOtherFuelTypes,
      isOpen_24_7:
          state.selectedWorkingModes.contains(WorkingModeEnum.open_24_7.key),
      isOpenNow: state.selectedWorkingModes.contains(WorkingModeEnum.open.key),
      facilities: state.selectedFacilities,
    ));
    if (result.isRight) {
      emit(
        state.copyWith(
          filteredFuelLocationIds: List<int>.generate(
            result.right.length,
            (index) => result.right[index].id,
          ),
        ),
      );
      add(GetLocationsFromLocal());
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _setFilterForMapLocations(
      LocationsFiltered event, Emitter<MapLocationsState> emit) {
    final connectorsSet = {
      ...state.selectedConnectorTypes,
      event.connectorTypes
    };
    final powersSet = {...state.selectedPowerTypes, event.powerTypes};
    final statusesSet = {...state.selectedStatuses, event.locationStatuses};
    final petrolSet = {...state.selectedPetrolTypes, event.petrolTypes};
    final otherFuelsSet = {
      ...state.selectedOtherFuelTypes,
      event.otherFuelTypes
    };
    final areConnectorsEqual =
        state.selectedConnectorTypes.length == connectorsSet.length;
    final arePowersEqual = state.selectedPowerTypes.length == powersSet.length;
    final areStatusesEqual =
        state.selectedStatuses.length == statusesSet.length;
    final chargersNotNeedToBeUpdated =
        areConnectorsEqual && arePowersEqual && areStatusesEqual;
    final arePetrolEqual = state.selectedPetrolTypes.length == petrolSet.length;
    final areOtherFuelsEqual =
        state.selectedOtherFuelTypes.length == otherFuelsSet.length;
    final fuelsNotNeedToBeUpdated = arePetrolEqual && areOtherFuelsEqual;
    emit(state.copyWith(
      selectedConnectorTypes: event.connectorTypes,
      selectedPowerTypes: event.powerTypes,
      selectedStatuses: event.locationStatuses,
      selectedPetrolTypes: event.petrolTypes,
      selectedOtherFuelTypes: event.otherFuelTypes,
    ));
    if (!chargersNotNeedToBeUpdated && !fuelsNotNeedToBeUpdated) {
      add(const GetFilteredLocations());
      return;
    }
    if (!chargersNotNeedToBeUpdated) {
      add(const GetFilteredChargeLocations());
      return;
    }
    add(const GetFilteredFuelLocations());
  }

  Future<bool> _saveChargeLocations(
      List<ChargeLocationEntity> locations) async {
    final result = await saveChargeLocations.call(locations);
    return result.isRight;
  }

  Future<bool> _saveFuelLocations(List<FuelLocationEntity> locations) async {
    final result = await saveFuelLocationList.call(locations);
    return result.isRight;
  }

  Future<Uint8List> _getChargerAppearance(ChargeLocationEntity location) async {
    final appearance = await MyFunctions.createImageFromWidget(
      ChargeLocationPinWidget(
        statuses: List<ConnectorStatus>.generate(
          location.connectorsStatus.length,
          (index) => ConnectorStatus.fromString(
            location.connectorsStatus[index],
          ),
        ),
      ),
    );
    return appearance!;
  }

  Future<Uint8List> _getFuelAppearance(
      bool isOpen, List<Map<String, FuelEntity>> fuelList) async {
    final appearance = await MyFunctions.createImageFromWidget(
      FuelLocationCollectionPin(
        isOpen: isOpen,
        fuelList: fuelList,
      ),
    );

    return appearance!;
  }

  List<Map<String, FuelEntity>> getFuelList(FuelListEntity fuelList) {
    final list = <Map<String, FuelEntity>>[];
    if (fuelList.petrol.price != -1) {
      list.add({'petrol': fuelList.petrol});
    }
    if (fuelList.methane.price != -1) {
      list.add({'methane': fuelList.methane});
    }
    if (fuelList.propane.price != -1) {
      list.add({'propane': fuelList.propane});
    }
    if (fuelList.diesel.price != -1) {
      list.add({'diesel': fuelList.diesel});
    }
    return list;
  }

  EventTransformer<E> debounceRestartable<E>() {
    return (events, mapper) {
      return events.switchMap(mapper);
    };
  }
}
