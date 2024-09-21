import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/enums/connector_status.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';
import 'package:i_watt_app/features/common/domain/usecases/get_vendor_single_usecase.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/get_locations_from_local_params.dart';
import 'package:i_watt_app/features/map/domain/usecases/check_if_locations_db_updated.dart';
import 'package:i_watt_app/features/map/domain/usecases/delete_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_created_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_deleted_locations.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_locations_from_local_source_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_map_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_updated_locations.dart';
import 'package:i_watt_app/features/map/domain/usecases/save_location_list_usecase.dart';
import 'package:i_watt_app/features/map/presentation/widgets/location_pin_widget.dart';

part 'map_locations_event.dart';
part 'map_locations_state.dart';

class MapLocationsBloc extends Bloc<MapLocationsEvent, MapLocationsState> {
  final GetLocationsFromLocalSourceUseCase getLocationsFromLocalSourceUseCase;
  final GetMapLocationsUseCase getLocationsUseCase;
  final SaveLocationListUseCase saveLocationListUseCase;
  final GetCreatedLocationsUseCase getCreatedLocationsUseCase;
  final GetUpdatedLocationsUseCase getUpdatedLocationsUseCase;
  final GetDeletedLocationsUseCase getDeletedLocationsUseCase;
  final DeleteLocationsUseCase deleteLocationsUseCase;
  final GetVendorSingleUseCase getVendorSingleUseCase;
  final CheckIfLocationsDbUpdatedUseCase checkIfLocationsDbUpdatedUseCase;
  final BuildContext context;
  late final notIntegratedLocationAppearence;

  MapLocationsBloc(
    this.getLocationsFromLocalSourceUseCase,
    this.getLocationsUseCase,
    this.saveLocationListUseCase,
    this.getCreatedLocationsUseCase,
    this.getUpdatedLocationsUseCase,
    this.getDeletedLocationsUseCase,
    this.deleteLocationsUseCase,
    this.getVendorSingleUseCase,
    this.checkIfLocationsDbUpdatedUseCase,
    this.context,
  ) : super(const MapLocationsState()) {
    on<GetLocationsFromLocal>(_getLocationsFromLocal);
    on<GeAllLocationsFromRemoteEvent>(_getAllLocationsFromRemote);
    on<SetFilterForMapLocationsEvent>(_setFilterForMapLocations);
    on<GetFilteredLocations>(_getFilteredLocations);
    on<SetVendorForMapLocationsEvent>(_setVendorForMapLocations);

    setLocations();
  }

  void setLocations() async {
    final areLocationsFetchedBefore = StorageRepository.getBool(StorageKeys.areLocationsFetched, defValue: false);
    final locationsDbUpdated = await checkIfLocationsDbUpdated();
    notIntegratedLocationAppearence = await _getLocationAppearance(
      isIntegrated: false,
      logo: '',
      stationStatuses: [],
      dark: false,
    );
    if (!areLocationsFetchedBefore || true) {
      add(const GeAllLocationsFromRemoteEvent());
    } else {
      updateLocalSource();
    }
  }

  Future<bool> checkIfLocationsDbUpdated() async {
    final lastFetch = StorageRepository.getString(StorageKeys.locationsLastFetch);
    if (lastFetch.isEmpty) return true;
    final result = await checkIfLocationsDbUpdatedUseCase.call(lastFetch);
    if (result.isRight) {
      return result.right;
    }
    return false;
  }

  void _getLocationsFromLocal(GetLocationsFromLocal event, Emitter<MapLocationsState> emit) async {
    final result = await getLocationsFromLocalSourceUseCase.call(
      GetLocationsFromLocalParams(
        southWestLongitude: state.southWestLongitude,
        southWestLatitude: state.southWestLatitude,
        northEastLongitude: state.northEastLongitude,
        northEastLatitude: state.northEastLatitude,
        locationIds: state.filteredLocationIds,
      ),
    );
    if (result.isRight) {
      emit(state.copyWith(
        getChargeLocationsStatus: FormzSubmissionStatus.success,
        chargeLocations: [...result.right],
      ));
    } else {
      emit(state.copyWith(
        getChargeLocationsStatus: FormzSubmissionStatus.failure,
      ));
    }
  }

  void _getAllLocationsFromRemote(GeAllLocationsFromRemoteEvent event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getLocationsFromRemoteStatus: FormzSubmissionStatus.inProgress));
    final result = await getLocationsUseCase.call(const GetChargeLocationParamEntity());
    if (result.isRight) {
      final locationList = [...result.right];
      final beforeFetch = DateTime.now();
      for (int i = 0; i < locationList.length; i++) {
        final locationAppearance = await setLocationAppearance(locationList[i]);
        locationList[i] = locationList[i].copyWith(
          locationAppearance: base64Encode(locationAppearance),
        );
      }
      final afterFetch = DateTime.now();
      print('Fetch time: ${afterFetch.difference(beforeFetch).inMilliseconds}');
      final saved = await _saveLocations(locationList);
      if (saved) {
        await StorageRepository.putBool(key: StorageKeys.areLocationsFetched, value: true);
        emit(state.copyWith(getLocationsFromRemoteStatus: FormzSubmissionStatus.success));
        add(GetLocationsFromLocal());
      } else {
        await StorageRepository.putBool(key: StorageKeys.areLocationsFetched, value: false);
      }
    }
  }

  void _setFilterForMapLocations(SetFilterForMapLocationsEvent event, Emitter<MapLocationsState> emit) {
    emit(state.copyWith(
      selectedConnectorTypes: event.connectorTypes,
      selectedPowerTypes: event.powerTypes,
      selectedVendors: event.vendors,
      selectedStatuses: event.locationStatuses,
      integrated: event.integrated,
    ));
    add(const GetFilteredLocations());
  }

  void _getFilteredLocations(GetFilteredLocations event, Emitter<MapLocationsState> emit) async {
    emit(state.copyWith(getChargeLocationsStatus: FormzSubmissionStatus.inProgress));
    final result = await getLocationsUseCase.call(GetChargeLocationParamEntity(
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
          filteredLocationIds: List<int>.generate(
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
    add(const GetFilteredLocations());
  }

  void updateLocalSource() async {
    final createdLocationsResult = await saveCreatedLocations();
    if (createdLocationsResult) {
      await saveUpdatedLocations();
    }
    await _deleteLocations();
    add(GetLocationsFromLocal());
  }

  Future<bool> saveCreatedLocations() async {
    final result = await getCreatedLocationsUseCase.call(NoParams());
    if (result.isRight) {
      final locationList = [...result.right];
      for (int i = 0; i < locationList.length; i++) {
        final locationAppearance = await setLocationAppearance(locationList[i]);
        locationList[i] = locationList[i].copyWith(
          locationAppearance: base64Encode(locationAppearance),
        );
      }
      return _saveLocations(locationList);
    }
    return false;
  }

  Future<bool> saveUpdatedLocations() async {
    final result = await getUpdatedLocationsUseCase.call(NoParams());
    if (result.isRight) {
      final locationList = [...result.right];
      for (int i = 0; i < locationList.length; i++) {
        final locationAppearance = await setLocationAppearance(locationList[i]);
        locationList[i] = locationList[i].copyWith(
          locationAppearance: base64Encode(locationAppearance),
        );
      }
      return _saveLocations(locationList);
    }
    return false;
  }

  Future<bool> _saveLocations(List<ChargeLocationEntity> locations) async {
    final result = await saveLocationListUseCase.call(locations);
    return result.isRight;
  }

  Future<bool> _deleteLocations() async {
    final locationIds = await getDeletedLocationsUseCase.call(NoParams());
    if (locationIds.isRight) {
      final result = await deleteLocationsUseCase.call(locationIds.right);
      return result.isRight;
    }
    return locationIds.isRight;
  }

  Future<Uint8List> setLocationAppearance(ChargeLocationEntity location) async {
    if (location.vendor.integrated) {
      final light = await _getLocationAppearance(
        logo: location.logo,
        isIntegrated: location.vendor.integrated,
        dark: false,
        stationStatuses: List<ConnectorStatus>.generate(
          location.connectorsStatus.length,
          (index) => ConnectorStatus.fromString(location.connectorsStatus[index]),
        ),
      );

      return light;
    }
    return notIntegratedLocationAppearence;
  }

  Future<Uint8List> _getLocationAppearance({
    required List<ConnectorStatus> stationStatuses,
    required String logo,
    bool isSelected = false,
    bool withLuminosity = false,
    required bool isIntegrated,
    required bool dark,
  }) async {
    if (logo.isNotEmpty) {
      await precacheImage(CachedNetworkImageProvider(logo), context);
    }
    final image = await MyFunctions.createImageFromWidget(
      LocationPinWidget(
        logo: logo,
        statuses: stationStatuses,
        adjustSaturation: withLuminosity,
        isSelected: isSelected,
        isIntegrated: isIntegrated,
      ),
    );
    return image!;
  }
}
