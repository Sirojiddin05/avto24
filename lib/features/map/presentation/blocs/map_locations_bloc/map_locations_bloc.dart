import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/enums/connector_status.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';
import 'package:i_watt_app/features/common/domain/usecases/get_vendor_single_usecase.dart';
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

part 'map_locations_event.dart';
part 'map_locations_state.dart';

class MapLocationsBloc extends Bloc<MapLocationsEvent, MapLocationsState> {
  final GetChargeLocationsFromLocalSourceUseCase getChargeLocationsFromLocal;
  final GetMapChargeLocationsUseCase getChargeLocations;
  final GetFuelLocationsUseCase getFuelLocations;
  final GetFuelLocationsFromLocalSourceUseCase getFuelLocationsFromLocal;
  final SaveChargeLocationListUseCase saveChargeLocations;
  final SaveFuelLocationListUseCase saveFuelLocationList;
  final GetVendorSingleUseCase getVendorSingleUseCase;
  final CheckIfLocationsDbUpdatedUseCase checkIfLocationsDbUpdatedUseCase;
  final BuildContext context;

  MapLocationsBloc(
    this.getChargeLocationsFromLocal,
    this.getChargeLocations,
    this.getFuelLocations,
    this.getFuelLocationsFromLocal,
    this.saveChargeLocations,
    this.saveFuelLocationList,
    this.getVendorSingleUseCase,
    this.checkIfLocationsDbUpdatedUseCase,
    this.context,
  ) : super(const MapLocationsState()) {
    on<GetLocationsFromLocal>(_getLocationsFromLocal);
    on<GeAllLocationsFromRemoteEvent>(_getAllLocationsFromRemote);
    on<ChargeLocationsFilteredEvent>(_setFilterForMapLocations);
    on<GetFilteredChargeLocations>(_getFilteredChargeLocations);
    on<SetVendorForMapLocationsEvent>(_setVendorForMapLocations);
    on<VisibleRegionsChangedEvent>(_visibleRegionsChanged);
    add(const GeAllLocationsFromRemoteEvent());
  }

  void _getAllLocationsFromRemote(GeAllLocationsFromRemoteEvent event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getLocationsFromRemoteStatus: FormzSubmissionStatus.inProgress));
    final chargersResult = getChargeLocations.call(const GetLocationParamEntity());
    final fuelsResult = getFuelLocations.call(const GetFuelLocationsParams());
    final before = DateTime.now();
    final results = await Future.wait([chargersResult, fuelsResult]);
    if (results[0].isRight && results[1].isRight) {
      final chargers = <ChargeLocationEntity>[...(results[0].right as List<ChargeLocationEntity>)];
      final fuels = <FuelLocationEntity>[...(results[1].right as List<FuelLocationEntity>)];
      final count = chargers.length > fuels.length ? chargers.length : fuels.length;
      final before = DateTime.now();
      for (int i = 0; i < count; i++) {
        if (i < chargers.length) {
          final appearance = await _getChargerAppearance(chargers[i]);
          chargers[i] = chargers[i].copyWith(locationAppearance: base64Encode(appearance));
        }
        if (i < fuels.length) {
          final fuelList = getFuelList(fuels[i].fuels);
          if (fuelList.isEmpty) {
            continue;
          }
          final appearance = await _getFuelAppearance(
            fuels[i].isOpenNow,
            fuelList,
          );
          fuels[i] = fuels[i].copyWith(locationAppearance: base64Encode(appearance));
        }
      }
      final after = DateTime.now();
      print('after ${after.difference(before)}');
      final chargerSave = _saveChargeLocations(chargers);
      final fuelSave = _saveFuelLocations(fuels);
      final saved = await Future.wait([chargerSave, fuelSave]);
      if (saved[0] && saved[1]) {
        await StorageRepository.putBool(key: StorageKeys.areLocationsFetched, value: true);
        emit(
          state.copyWith(
            getLocationsFromRemoteStatus: FormzSubmissionStatus.success,
          ),
        );
      } else {
        await StorageRepository.putBool(key: StorageKeys.areLocationsFetched, value: false);
      }
    } else {
      emit(state.copyWith(getLocationsFromRemoteStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getLocationsFromLocal(GetLocationsFromLocal event, Emitter<MapLocationsState> emit) async {
    final chargersResult = getChargeLocationsFromLocal.call(
      GetChargeLocationsFromLocalSourceParams(
        locationIds: state.filteredChargeLocationIds,
        visibleRegion: state.visibleBounds,
      ),
    );
    final fuelsResult = getFuelLocationsFromLocal.call(
      GetFuelLocationsFromLocalParams(
        locationIds: state.filteredFuelLocationIds,
        visibleRegion: state.visibleBounds,
      ),
    );
    final result = await Future.wait([chargersResult, fuelsResult]);
    if (result[0].isRight && result[1].isRight) {
      emit(
        state.copyWith(
          getChargeLocationsStatus: FormzSubmissionStatus.success,
          chargeLocations: [...(result[0].right as List<ChargeLocationEntity>)],
          fuelLocations: [...(result[1].right as List<FuelLocationEntity>)],
        ),
      );
    } else {
      emit(
        state.copyWith(
          getChargeLocationsStatus: FormzSubmissionStatus.failure,
        ),
      );
    }
  }

  void _visibleRegionsChanged(VisibleRegionsChangedEvent event, Emitter<MapLocationsState> emit) {
    emit(state.copyWith(visibleBounds: event.visibleRegion));
    add(GetLocationsFromLocal());
  }

  void _setFilterForMapLocations(ChargeLocationsFilteredEvent event, Emitter<MapLocationsState> emit) {
    emit(state.copyWith(
      selectedConnectorTypes: event.connectorTypes,
      selectedPowerTypes: event.powerTypes,
      selectedVendors: event.vendors,
      selectedStatuses: event.locationStatuses,
      integrated: event.integrated,
    ));
    add(const GetFilteredChargeLocations());
  }

  void _getFilteredChargeLocations(GetFilteredChargeLocations event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getChargeLocationsStatus: FormzSubmissionStatus.inProgress));
    final result = await getChargeLocations.call(GetLocationParamEntity(
      integrated: state.integrated,
      connectorType: state.selectedConnectorTypes,
      powerType: state.selectedPowerTypes,
      vendors: List<int>.generate(
        state.selectedVendors.length,
        (index) => state.selectedVendors[index].id,
      ),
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
      add(GetLocationsFromLocal());
    } else {
      emit(state.copyWith(getChargeLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _setVendorForMapLocations(SetVendorForMapLocationsEvent event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getChargeLocationsStatus: FormzSubmissionStatus.inProgress));
    final result = await getVendorSingleUseCase.call(event.vendor);
    if (result.isRight) {
      emit(state.copyWith(
        selectedVendors: [result.right],
      ));
    }
    add(const GetFilteredChargeLocations());
  }

  Future<bool> _saveChargeLocations(List<ChargeLocationEntity> locations) async {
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

  Future<Uint8List> _getFuelAppearance(bool isOpen, List<Map<String, FuelEntity>> fuelList) async {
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
}
