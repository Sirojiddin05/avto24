import 'dart:convert';
import 'dart:math';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/config/map_sources.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/enums/car_on_map.dart';
import 'package:i_watt_app/core/util/enums/connector_status.dart';
import 'package:i_watt_app/core/util/enums/other_fuel_types.dart';
import 'package:i_watt_app/core/util/enums/working_mode_enum.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/fuel_location_single_sheet.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_list_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/get_fuel_locations_from_local_params.dart';
import 'package:i_watt_app/features/map/domain/entities/get_locations_from_local_params.dart';
import 'package:i_watt_app/features/map/domain/entities/get_map_fuel_locations_params.dart';
import 'package:i_watt_app/features/map/domain/entities/location_entity.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_fuel_locations_from_local%20_source_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_fuel_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_locations_from_local_source_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_map_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/save_fuel_locations_usecase.dart';
import 'package:i_watt_app/features/map/domain/usecases/save_location_list_usecase.dart';
import 'package:i_watt_app/features/map/presentation/widgets/charge_location_pin_widget.dart';
import 'package:i_watt_app/features/map/presentation/widgets/fuel_location_collection_pin.dart';
import 'package:i_watt_app/features/profile/presentation/widgets/car_on_map_sheet.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:rxdart/rxdart.dart';
import 'dart:developer' as dev;

part 'map_event.dart';

part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final GetChargeLocationsFromLocalSourceUseCase getChargeLocationsFromLocal;
  final GetMapChargeLocationsUseCase getChargeLocations;
  final GetFuelLocationsUseCase getFuelLocations;
  final GetFuelLocationsFromLocalSourceUseCase getFuelLocationsFromLocal;
  final SaveChargeLocationListUseCase saveChargeLocations;
  final SaveFuelLocationListUseCase saveFuelLocationList;
  late final MapLibreMapController mapController;
  late final BuildContext context;

  MapBloc(
    this.getChargeLocationsFromLocal,
    this.getChargeLocations,
    this.getFuelLocations,
    this.getFuelLocationsFromLocal,
    this.saveChargeLocations,
    this.saveFuelLocationList,
  ) : super(const MapState()) {
    on<InitializeMapControllerEvent>(_initializeController);
    on<ZoomInEvent>(_zoomIn, transformer: droppable());
    on<ZoomOutEvent>(_zoomOut, transformer: droppable());
    on<ChangeLuminosityStateEvent>(_changeLuminosityState,
        transformer: droppable());
    on<SetCarOnMapEvent>(_setCarOnMap);
    on<SetPresentPlaceMarks>(_setPresentPlaceMarks);
    on<CameraMovedEvent>(_cameraMoved);
    on<SetLocationSingleOpened>(_setLocationSingleOpened);
    on<MapCameraMovedEvent>(_moveMapCamera);
    on<SetUserLocationEvent>(_setUserLocationEvent);
    on<GetLocationsFromLocal>(_getLocationsFromLocal);
    on<GeLocationsFromRemoteEvent>(_getLocationsFromRemote,
        transformer: debounceRestartable());
    on<LocationsFiltered>(_setFilterForMapLocations);
    on<LocationsFilteredByFacilities>(_locationsFilteredByFacilities);
    on<FuelLocationsFilteredByWorkingModes>(
        _fuelLocationsFilteredByWorkingModes);
    on<LocationsFilteredByFuelTypes>(_locationsFilteredByFuelTypes);
    on<GetFilteredChargeLocations>(_getFilteredChargeLocations);
    on<GetFilteredFuelLocations>(_getFilteredFuelLocations);
    on<GetFilteredLocations>(_getFilteredLocations);
    on<GetOnlyChargersEvent>(_getOnlyChargers);
    on<GetOnlyFuelsEvent>(_getOnlyFuels);
  }

  void _setUserLocationEvent(
      SetUserLocationEvent event, Emitter<MapState> emit) async {
    final lat = event.lat;
    final long = event.long;
    if (state.userCurrentLat != event.lat ||
        state.userCurrentLong != event.long) _setUserLocationObject(lat, long);
    emit(state.copyWith(userCurrentLat: lat, userCurrentLong: long));
    add(MapCameraMovedEvent(lat, long, 16));
  }

  void _initializeController(
      InitializeMapControllerEvent event, Emitter<MapState> emit) async {
    mapController = event.mapController;
    context = event.context;
    final lastLat =
        StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final lastLong =
        StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    emit(state.copyWith(isMapInitialized: true));
    if (lastLat != -1 && lastLong != -1) {
      add(MapCameraMovedEvent(lastLat, lastLong, 14));
    }
    mapController.onFeatureTapped.add(_onFeatureTapped);
    add(const GetLocationsFromLocal());
    add(const GeLocationsFromRemoteEvent());
  }

  void _onFeatureTapped(
      dynamic id, Point<double> point, LatLng coordinates) async {
    print('_onFeatureTapped');
    final res = await mapController.queryRenderedFeatures(
        point, ['clusters', 'unclustered-point', 'user-location-layer'], null);
    print('queryRenderedFeatures $res');
    if (res.isEmpty) return;
    if (res.first['properties'].containsKey('cluster')) {
      final lat = res.first['geometry']['coordinates'][1];
      final long = res.first['geometry']['coordinates'][0];
      final pointCount = res.first['properties']['point_count'];
      final coordinates = LatLng(lat, long);
      _handleClusterTap(coordinates, pointCount);
    } else if (res.first['properties']['id'] == 'user-location') {
      _handleUserLocationTap();
    } else {
      final pointId = res.first['properties']['id'];
      final type = res.first['properties']['type'];
      final lat = res.first['geometry']['coordinates'][1];
      final long = res.first['geometry']['coordinates'][0];
      _handlePointTap(
        pointId,
        lat,
        long,
        type,
        res.first['properties']['location-data'],
      );
    }
  }

  void _setCarOnMap(SetCarOnMapEvent event, Emitter<MapState> emit) async {
    if (state.userCurrentLat == -1 || state.userCurrentLong == -1) return;
    _setUserLocationObject(state.userCurrentLat, state.userCurrentLong);
  }

  void _setLocationSingleOpened(
      SetLocationSingleOpened event, Emitter<MapState> emit) {
    emit(state.copyWith(locationSingleOpened: event.isOpened));
  }

  void _setPresentPlaceMarks(
      SetPresentPlaceMarks event, Emitter<MapState> emit) async {
    final chargers = List.generate(
      event.chargeLocations.length,
      (index) {
        return MapLocationEntity(
          type: LocationType.CHARGE,
          id: index,
          chargeLocation: event.chargeLocations[index],
        );
      },
    );
    final fuels = List.generate(event.fuelLocations.length, (index) {
      return MapLocationEntity(
        type: LocationType.FUEL,
        id: chargers.length + index,
        fuelLocation: event.fuelLocations[index],
      );
    });
    _setLocations([...chargers, ...fuels]);
  }

  void _changeLuminosityState(
      ChangeLuminosityStateEvent event, Emitter<MapState> emit) async {
    // if (state.hasLuminosity == event.hasLuminosity) return;
    // final hasLocationAccess = state.locationAccessStatus.isPermissionGranted;
    // if (event.hasLuminosity) {
    //   if (hasLocationAccess) return;
    //   emit(state.copyWith(hasLuminosity: true));
    //   mapController.loadStyleURI(MapboxStyles.LIGHT);
    //   return;
    // }
    // emit(state.copyWith(hasLuminosity: false));
    // mapController.loadStyleURI(MapboxStyles.STANDARD);
    // if (hasLocationAccess) return;
    // await Future.delayed(const Duration(seconds: 10));
    // add(const ChangeLuminosityStateEvent(hasLuminosity: true));
  }

  void _cameraMoved(CameraMovedEvent event, Emitter<MapState> emit) async {
    add(const ChangeLuminosityStateEvent(hasLuminosity: false));
  }

  void _zoomIn(ZoomInEvent event, Emitter<MapState> emit) async {
    await mapController.animateCamera(CameraUpdate.zoomIn(),
        duration: AppConstants.animationDuration);
  }

  void _zoomOut(ZoomOutEvent event, Emitter<MapState> emit) async {
    mapController.animateCamera(CameraUpdate.zoomOut(),
        duration: AppConstants.animationDuration);
  }

  void _setLocations(List<MapLocationEntity> locations) async {
    await mapController.removeLayer('cluster-count');
    await mapController.removeLayer('clusters');
    await mapController.removeLayer('unclustered-point');
    await mapController.removeSource("earthquakes");
    await mapController.removeSource("earthquakes");
    _addImagesToMap(locations);

    mapController.addSource("earthquakes",
        GeojsonSourceProperties.fromJson(MapSources.clusterSource(locations)));
    await mapController.addSymbolLayer(
      'earthquakes',
      'unclustered-point',
      SymbolLayerProperties.fromJson(
        MapSources.unClusteredPointLayer(),
      ),
    );
    await mapController.addSymbolLayer(
      'earthquakes',
      'clusters',
      SymbolLayerProperties.fromJson(
        MapSources.clustersLayer(),
      ),
    );
    await mapController.addSymbolLayer(
      'earthquakes',
      'cluster-count',
      SymbolLayerProperties.fromJson(MapSources.clusterCountLayer()),
    );
    await mapController.setFilter(
      'clusters',
      ["has", "point_count"],
    );
  }

  void _moveMapCamera(MapCameraMovedEvent event, Emitter<MapState> emit) async {
    final nePos = LatLng(event.lat, event.long);
    final newCameraPosition = CameraPosition(target: nePos, zoom: event.zoom);
    mapController
        .animateCamera(CameraUpdate.newCameraPosition(newCameraPosition));
  }

  void _setUserLocationObject(double latitude, double longitude) async {
    await mapController.removeLayer('user-location-layer');
    await mapController.removeSource('user-location');
    final imagePath =
        CarOnMap.defineType(StorageRepository.getString(StorageKeys.carOnMap))
            .imageOnMap;
    final image = await rootBundle.load(imagePath);
    final uInt = image.buffer.asUint8List();
    _addSingleImageToMap('user-location', uInt);
    await mapController.addSource(
      'user-location',
      GeojsonSourceProperties.fromJson(
        MapSources.userLocationSource(latitude, longitude),
      ),
    );
    await mapController.addSymbolLayer(
      'user-location',
      'user-location-layer',
      SymbolLayerProperties.fromJson(
        MapSources.userLocationLayer(),
      ),
    );
  }

  void _handleClusterTap(LatLng coors, int featureCount) async {
    final zoom = _determineZoomLevel(featureCount);
    add(MapCameraMovedEvent(coors.latitude, coors.longitude, zoom));
  }

  void _handlePointTap(int id, double lat, double lng, String type,
      Map<String, dynamic> locationData) async {
    add(MapCameraMovedEvent(lat, lng, 18));
    add(const SetLocationSingleOpened(isOpened: true));
    if (type == LocationType.FUEL.name) {
      // title: '${location.vendor.name} "${location.locationName}"',
      // address: location.address,
      // distance: location.distance,
      // midSize: false,
      // id: location.id,
      // latitude: location.latitude,
      // longitude: location.longitude,
      await showFuelLocationSingle(context, locationData['id']);
    } else {
      await showChargeLocationSingle(
        context,
        id: locationData['id'],
        latitude: lat,
        longitude: lng,
        title: locationData['title'],
        address: locationData['address'],
      );
    }
    add(const SetLocationSingleOpened(isOpened: false));
  }

  void _handleUserLocationTap() async {
    final isSamePosition = await _isSamePosition(
        LatLng(state.userCurrentLat, state.userCurrentLong));
    if (isSamePosition) {
      showCarOnMapSheet(context);
    } else {
      add(MapCameraMovedEvent(state.userCurrentLat, state.userCurrentLong, 16));
    }
  }

  void _addImagesToMap(List<MapLocationEntity> locations) async {
    final clusterImage = await rootBundle.load(AppImages.clusterMark);
    final imageData = clusterImage.buffer.asUint8List();

    _addSingleImageToMap('cluster-icon', imageData);
    for (var location in locations) {
      final id = 'unclustered-point-${location.id}';
      final imageData = base64Decode(location.locationAppearance);
      _addSingleImageToMap(id, imageData);
    }
  }

  void _addSingleImageToMap(String id, Uint8List image) async {
    mapController.addImage(id, image);
  }

  Future<bool> _isSamePosition(LatLng position) async {
    final cameraState = mapController.cameraPosition;
    final center = cameraState?.target;
    final zoomLevel = cameraState?.zoom;
    final isSameLat = center?.latitude.toStringAsFixed(6) ==
        position.latitude.toStringAsFixed(6);
    final isSameLong = center?.longitude.toStringAsFixed(6) ==
        position.longitude.toStringAsFixed(6);
    final isSameZoom = zoomLevel == 18;
    return isSameLat && isSameLong && isSameZoom;
  }

  double _determineZoomLevel(int featureCount) {
    if (featureCount <= 2) {
      return 18.0;
    } else if (featureCount <= 4) {
      return 15.0;
    } else if (featureCount <= 5) {
      return 13.0;
    } else if (featureCount <= 10) {
      return 12.0;
    } else if (featureCount <= 20) {
      return 11.0;
    } else {
      return 10.0;
    }
  }

  EventTransformer<MyEvent> debounce<MyEvent>(Duration duration) {
    return (events, mapper) {
      return events.debounceTime(duration).flatMap(mapper);
    };
  }

  void _getLocationsFromRemote(
      GeLocationsFromRemoteEvent event, Emitter<MapState> emit) async {
    emit(state.copyWith(
        getLocationsFromRemoteStatus: FormzSubmissionStatus.inProgress));
    final chargersResult =
        getChargeLocations.call(const GetLocationParamEntity());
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
      final areLocationsFetchedBefore = StorageRepository.getBool(
          StorageKeys.areLocationsFetchedOnce,
          defValue: false);
      if (areLocationsFetchedBefore) {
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
                await _getFuelAppearance(fuelList, fuels[i].isOpenNow);
            fuels[i] =
                fuels[i].copyWith(locationAppearance: base64Encode(appearance));
          }
        }
      } else {
        for (int i = 0; i < count; i++) {
          if (i < chargers.length) {
            final appearance = MapSources.getPointAppearance('charger', true);
            chargers[i] = chargers[i]
                .copyWith(locationAppearance: base64Encode(appearance));
          }
          if (i < fuels.length) {
            final fuelList = getFuelList(fuels[i].fuels);
            if (fuelList.isEmpty) {
              continue;
            }
            final appearance = MapSources.getPointAppearance(
                fuelList.first.keys.first, fuels[i].isOpenNow);
            fuels[i] =
                fuels[i].copyWith(locationAppearance: base64Encode(appearance));
          }
        }
      }
      final chargerSave = _saveChargeLocations(chargers);
      final fuelSave = _saveFuelLocations(fuels);
      final saved = await Future.wait([chargerSave, fuelSave]);
      if (saved[0] && saved[1]) {
        await StorageRepository.putBool(
            key: StorageKeys.areLocationsFetchedOnce, value: true);
        await StorageRepository.putBool(
            key: StorageKeys.areLocationsFetched, value: true);
        add(const GetLocationsFromLocal());
        if(!areLocationsFetchedBefore){
          await saveNewAppearance(count, chargers, fuels);
          add(const GetLocationsFromLocal());
        }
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

  Future<bool> saveNewAppearance(int count, List<ChargeLocationEntity> chargers,
      List<FuelLocationEntity> fuels) async {
    await StorageRepository.putBool(
        key: StorageKeys.areLocationsFetchedOnce, value: true);
    for (int i = 0; i < count; i++) {
      if (i < chargers.length) {
        final appearance = await _getChargerAppearance(chargers[i]);
        chargers[i] =
            chargers[i].copyWith(locationAppearance: base64Encode(appearance));
      }
      if (i < fuels.length) {
        final fuelList = getFuelList(fuels[i].fuels);
        if (fuelList.isEmpty) {
          continue;
        }
        final appearance =
            await _getFuelAppearance(fuelList, fuels[i].isOpenNow);
        fuels[i] =
            fuels[i].copyWith(locationAppearance: base64Encode(appearance));
      }
    }
    final chargerSave = _saveChargeLocations(chargers);
    final fuelSave = _saveFuelLocations(fuels);
    final saved = await Future.wait([chargerSave, fuelSave]);
    return saved.first && saved[1];
  }

  void _fuelLocationsFilteredByWorkingModes(
      FuelLocationsFilteredByWorkingModes event, Emitter<MapState> emit) {
    emit(state.copyWith(selectedWorkingModes: event.workingModes));
    add(const GetFilteredFuelLocations());
  }

  void _locationsFilteredByFuelTypes(
    LocationsFilteredByFuelTypes event,
    Emitter<MapState> emit,
  ) {
    emit(
      state.copyWith(
        selectedPetrolTypes: event.petrolTypes,
        selectedOtherFuelTypes: event.otherFuelTypes,
      ),
    );
    final petrolTypes = event.petrolTypes;
    final otherFuelTypes = event.otherFuelTypes;
    final containsChargers =
        otherFuelTypes.contains(OtherFuelTypes.chargingStations.key);
    if (event.petrolTypes.isEmpty &&
        containsChargers &&
        event.otherFuelTypes.length == 1) {
      add(const GetOnlyChargersEvent());
    }
    if (!containsChargers &&
        (otherFuelTypes.isNotEmpty || petrolTypes.isNotEmpty)) {
      add(const GetOnlyFuelsEvent());
    } else {
      add(const GetFilteredFuelLocations());
    }
  }

  void _getOnlyChargers(
    GetOnlyChargersEvent event,
    Emitter<MapState> emit,
  ) async {
    emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.inProgress));
    final result = await getChargeLocations.call(GetLocationParamEntity(
      connectorType: state.selectedConnectorTypes,
      powerType: state.selectedPowerTypes,
      locationStatuses: state.selectedStatuses,
    ));
    if (result.isRight) {
      final filteredIds = List<int>.generate(
        result.right.length,
        (index) => result.right[index].id,
      );
      final chargersResult = await getChargeLocationsFromLocal.call(
        GetChargeLocationsFromLocalSourceParams(
          locationIds: filteredIds,
        ),
      );
      if (chargersResult.isRight) {
        final locations = List.generate(
          chargersResult.right.length,
          (index) {
            return MapLocationEntity(
              type: LocationType.CHARGE,
              id: index,
              chargeLocation: chargersResult.right[index],
            );
          },
        );
        _setLocations(locations);
        emit(
          state.copyWith(
            getLocationsStatus: FormzSubmissionStatus.success,
            filteredChargeLocationIds: filteredIds,
            filteredFuelLocationIds: [],
          ),
        );
      }
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getOnlyFuels(GetOnlyFuelsEvent event, Emitter<MapState> emit) async {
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
      final filteredIds = List<int>.generate(
        result.right.length,
        (index) => result.right[index].id,
      );
      final fuelsResult = await getFuelLocationsFromLocal.call(
        GetFuelLocationsFromLocalParams(
          locationIds: filteredIds,
        ),
      );
      if (fuelsResult.isRight) {
        final locations = List.generate(fuelsResult.right.length, (index) {
          return MapLocationEntity(
            type: LocationType.FUEL,
            id: index,
            fuelLocation: fuelsResult.right[index],
          );
        });
        _setLocations(locations);
        emit(
          state.copyWith(
            getLocationsStatus: FormzSubmissionStatus.success,
            filteredFuelLocationIds: filteredIds,
            filteredChargeLocationIds: [],
          ),
        );
      }
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _locationsFilteredByFacilities(
      LocationsFilteredByFacilities event, Emitter<MapState> emit) {
    emit(state.copyWith(selectedFacilities: event.facilities));
    add(const GetFilteredFuelLocations());
  }

  void _getLocationsFromLocal(
      GetLocationsFromLocal event, Emitter<MapState> emit) async {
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
      final chargeLocations = List.generate(
        chargers.length,
        (index) {
          return MapLocationEntity(
            type: LocationType.CHARGE,
            id: index,
            chargeLocation: chargers[index],
          );
        },
      );
      final fuelLocations = List.generate(fuels.length, (index) {
        return MapLocationEntity(
          type: LocationType.FUEL,
          id: chargers.length + index,
          fuelLocation: fuels[index],
        );
      });
      _setLocations([...chargeLocations, ...fuelLocations]);
      emit(
        state.copyWith(
          getLocationsStatus: FormzSubmissionStatus.success,
        ),
      );
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getFilteredLocations(
      GetFilteredLocations event, Emitter<MapState> emit) async {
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
      GetFilteredChargeLocations event, Emitter<MapState> emit) async {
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
      add(const GetLocationsFromLocal());
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getFilteredFuelLocations(
      GetFilteredFuelLocations event, Emitter<MapState> emit) async {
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
      add(const GetLocationsFromLocal());
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _setFilterForMapLocations(
      LocationsFiltered event, Emitter<MapState> emit) {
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
      List<Map<String, FuelEntity>> fuels, bool isOpen) async {
    final appearance = await MyFunctions.createImageFromWidget(
      FuelLocationCollectionPin(
        isOpen: isOpen,
        fuelList: fuels,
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

  @override
  Future<void> close() {
    mapController.onFeatureTapped.remove(_onFeatureTapped);
    mapController.dispose();
    return super.close();
  }
}
