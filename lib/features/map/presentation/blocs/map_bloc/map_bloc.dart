import 'dart:convert';
import 'dart:math';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/config/map_sources.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/pin_images_db_helper.dart';
import 'package:avto_24_navigator_package/core/util/enums/car_on_map.dart';
import 'package:avto_24_navigator_package/core/util/enums/connector_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/enums/working_mode_enum.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/fuel_location_single_sheet.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/get_map_fuel_locations_params.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_fuel_locations_from_local%20_source_usecase.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_fuel_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_locations_from_local_source_usecase.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_map_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/charge_location_pin_widget.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/fuel_location_collection_pin.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/car_on_map_sheet.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:rxdart/rxdart.dart';
import 'package:flutter_svg/svg.dart' as svg;

part 'map_event.dart';

part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final PinImagesDbHelper pinImagesDbHelper;
  final GetChargeLocationsFromLocalSourceUseCase getChargeLocationsFromLocal;
  final GetMapChargeLocationsUseCase getChargeLocations;
  final GetFuelLocationsUseCase getFuelLocations;
  final GetFuelLocationsFromLocalSourceUseCase getFuelLocationsFromLocal;
  late final MapLibreMapController mapController;
  late final BuildContext context;

  MapBloc(
    this.pinImagesDbHelper,
    this.getChargeLocationsFromLocal,
    this.getChargeLocations,
    this.getFuelLocations,
    this.getFuelLocationsFromLocal,
  ) : super(
          MapState(
            selectedPetrolTypes: StorageRepository.getList(StorageKeys.filteredPetrolTypes),
            selectedOtherFuelTypes: StorageRepository.getList(StorageKeys.filteredOtherFuelTypes),
            selectedConnectorTypes: StorageRepository.getList(StorageKeys.filteredConnectors).map((e) => int.parse(e)).toList(),
            selectedPowerTypes: StorageRepository.getList(StorageKeys.filteredPowerTypes).map((e) => int.parse(e)).toList(),
          ),
        ) {
    on<InitializeMapControllerEvent>(_initializeController);
    on<ZoomInEvent>(_zoomIn, transformer: droppable());
    on<ZoomOutEvent>(_zoomOut, transformer: droppable());
    on<ChangeLuminosityStateEvent>(_changeLuminosityState, transformer: droppable());
    on<SetCarOnMapEvent>(_setCarOnMap);
    on<CameraMovedEvent>(_cameraMoved);
    on<SetLocationSingleOpened>(_setLocationSingleOpened);
    on<MapCameraMovedEvent>(_moveMapCamera);
    on<SetUserLocationEvent>(_setUserLocationEvent);
    on<GeLocationsEvent>(_getLocations, transformer: debounceRestartable());
    on<LocationsFiltered>(_locationsFiltered);
    on<LocationsFilteredByFacilities>(_locationsFilteredByFacilities);
    on<LocationsFilteredByFuelTypes>(_locationsFilteredByFuelTypes);
    on<LocationsFilteredByWorkingModes>(_locationsFilteredByWorkingModes);
    on<GetOnlyChargersEvent>(_getOnlyChargers);
    on<GetOnlyFuelsEvent>(_getOnlyFuels);
    on<StyleLoadedEvent>(_styleLoadedEvent);
  }

  void _initializeController(InitializeMapControllerEvent event, Emitter<MapState> emit) async {
    mapController = event.mapController;
    context = event.context;
    final lastLat = StorageRepository.getDouble(StorageKeys.latitude, defValue: 41.311081);
    final lastLong = StorageRepository.getDouble(StorageKeys.longitude, defValue: 69.240562);
    if (lastLat != -1 && lastLong != -1) {
      add(MapCameraMovedEvent(lastLat, lastLong, 14));
    }
  }

  void _styleLoadedEvent(StyleLoadedEvent event, Emitter<MapState> emit) async {
    await _addClusterImageToMap();
    mapController.onFeatureTapped.add(_onFeatureTapped);
    getSpecificTypeOfLocations(state.selectedPetrolTypes, state.selectedOtherFuelTypes);
    emit(state.copyWith(isMapInitialized: true));
  }

  void _setUserLocationEvent(SetUserLocationEvent event, Emitter<MapState> emit) async {
    final lat = event.lat;
    final long = event.long;
    if (state.userCurrentLat != event.lat || state.userCurrentLong != event.long) _setUserLocationObject(lat, long);
    emit(state.copyWith(userCurrentLat: lat, userCurrentLong: long));
    add(MapCameraMovedEvent(lat, long, 16));
  }

  void _setCarOnMap(SetCarOnMapEvent event, Emitter<MapState> emit) async {
    if (state.userCurrentLat == -1 || state.userCurrentLong == -1) return;
    _setUserLocationObject(state.userCurrentLat, state.userCurrentLong);
  }

  void _setLocationSingleOpened(SetLocationSingleOpened event, Emitter<MapState> emit) {
    emit(state.copyWith(locationSingleOpened: event.isOpened));
  }

  void _changeLuminosityState(ChangeLuminosityStateEvent event, Emitter<MapState> emit) async {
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
    await mapController.animateCamera(CameraUpdate.zoomIn(), duration: AppConstants.animationDuration);
  }

  void _zoomOut(ZoomOutEvent event, Emitter<MapState> emit) async {
    mapController.animateCamera(CameraUpdate.zoomOut(), duration: AppConstants.animationDuration);
  }

  Future<void> _addClusterImageToMap() async {
    final clusterImage = await rootBundle.load("packages/${AppConstants.packageName}/${AppImages.clusterMark}");
    final imageData = clusterImage.buffer.asUint8List();
    await _addSingleImageToMap('cluster-icon', imageData);
  }

  void _onFeatureTapped(dynamic id, Point<double> point, LatLng coordinates, String layerId) async {
    final res = await mapController.queryRenderedFeatures(point, ['clusters', 'unclustered-point', 'user-location-layer'], null);
    if (res.isEmpty) return;
    if (res.first['properties'].containsKey('cluster')) {
      final lat = res.first['geometry']['coordinates'][1];
      final long = res.first['geometry']['coordinates'][0];
      final pointCount = res.first['properties']['point_count'];
      print("#PC $pointCount");
      print("#PC $lat");
      print("#PC $long");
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
        pointId.toInt(),
        lat,
        long,
        type,
        res.first['properties']['location-data'],
      );
    }
  }

  Future<void> _setLocations(List<MapLocationEntity> locations) async {
    await clearMapLayers();
    await mapController.addSource("earthquakes", GeojsonSourceProperties.fromJson(MapSources.clusterSource(locations)));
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
      SymbolLayerProperties.fromJson(
        MapSources.clusterCountLayer(),
      ),
    );
    await mapController.setFilter(
      'clusters',
      ["has", "point_count"],
    );
  }

  void _moveMapCamera(MapCameraMovedEvent event, Emitter<MapState> emit) async {
    final nePos = LatLng(event.lat, event.long);
    final newCameraPosition = CameraPosition(target: nePos, zoom: event.zoom);
    mapController.animateCamera(CameraUpdate.newCameraPosition(newCameraPosition));
  }

  void _setUserLocationObject(double latitude, double longitude) async {
    await Future.wait([
      mapController.removeLayer('user-location-layer'),
      mapController.removeSource('user-location'),
    ]);
    final imagePath = CarOnMap.defineType(StorageRepository.getString(StorageKeys.carOnMap)).imageOnMap;
    final image = await rootBundle.load("packages/${AppConstants.packageName}/$imagePath");
    final uInt = image.buffer.asUint8List();
    await mapController.addImage('user-location', uInt);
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

  void _handlePointTap(int id, double lat, double lng, String type, Map<String, dynamic> locationData) async {
    add(MapCameraMovedEvent(lat - 0.00045, lng, 18));
    add(const SetLocationSingleOpened(isOpened: true));
    if (type == LocationType.FUEL.name) {
      // title: '${location.vendor.name} "${location.locationName}"',
      // address: location.address,
      // distance: location.distance,
      // midSize: false,
      // id: location.id,
      // latitude: location.latitude,
      // longitude: location.longitude,
      await showFuelLocationSingle(
        context,
        locationData['id'].toInt(),
        title: locationData['title'],
        address: locationData['address'],
      );
    } else {
      await showChargeLocationSingle(
        context,
        id: locationData['id'].toInt(),
        latitude: lat,
        longitude: lng,
        title: locationData['title'],
        address: locationData['address'],
      );
    }
    add(const SetLocationSingleOpened(isOpened: false));
  }

  void _handleUserLocationTap() async {
    final isSamePosition = await _isSamePosition(LatLng(state.userCurrentLat, state.userCurrentLong));
    if (isSamePosition) {
      showCarOnMapSheet(context);
    } else {
      add(MapCameraMovedEvent(state.userCurrentLat, state.userCurrentLong, 16));
    }
  }

  void _getLocations(GeLocationsEvent event, Emitter<MapState> emit) async {
    print('_getLocations');

    try {
      emit(state.copyWith(getLocationsFromRemoteStatus: FormzSubmissionStatus.inProgress));
      final chargersResult = getChargeLocations.call(GetLocationParamEntity(
        connectorType: state.selectedConnectorTypes,
        powerType: state.selectedPowerTypes,
        locationStatuses: state.selectedStatuses,
        facilities: state.selectedFacilities,
      ));
      final fuelsResult = getFuelLocations.call(GetFuelLocationsParams(
        locationStatuses: state.selectedStatuses,
        petrolTypes: state.selectedPetrolTypes,
        otherFuelTypes: state.selectedOtherFuelTypes,
        isOpen_24_7: state.selectedWorkingModes.contains(WorkingModeEnum.open_24_7.key),
        isOpenNow: state.selectedWorkingModes.contains(WorkingModeEnum.open.key),
        facilities: state.selectedFacilities,
      ));
      final results = await Future.wait([chargersResult, fuelsResult]);
      if (results[0].isLeft && results[1].isLeft) {
        emit(state.copyWith(getLocationsFromRemoteStatus: FormzSubmissionStatus.failure));
        return;
      }
      final List<MapLocationEntity> chargers = [];
      final List<MapLocationEntity> fuels = [];
      if (results.first.isRight) {
        final locations = <ChargeLocationEntity>[...(results[0].right as List<ChargeLocationEntity>)];
        chargers.addAll(
          List.generate(
            locations.length,
            (index) {
              return MapLocationEntity(
                type: LocationType.CHARGE,
                id: index,
                chargeLocation: locations[index],
              );
            },
          ),
        );
      }
      if (results[1].isRight) {
        final locations = <FuelLocationEntity>[...(results[1].right as List<FuelLocationEntity>)];
        fuels.addAll(
          List.generate(
            locations.length,
            (index) {
              return MapLocationEntity(
                type: LocationType.FUEL,
                id: chargers.length + index,
                fuelLocation: locations[index],
              );
            },
          ),
        );
      }
      final countOfBothTypesOfLocations = chargers.length > fuels.length ? chargers.length : fuels.length;
      for (int i = 0; i < countOfBothTypesOfLocations; i++) {
        if (i < chargers.length) {
          final appearance = await _getChargerAppearance(chargers[i].chargeLocation);
          chargers[i] = chargers[i].copyWith(
            chargeLocation: chargers[i].chargeLocation.copyWith(locationAppearance: base64Encode(appearance.$2)),
          );
          await _addUnClusteredImageToMap(appearance.$1, appearance.$2);
        }
        if (i < fuels.length) {
          final fuelList = MyFunctions.getFuelList(fuels[i].fuelLocation.fuels);
          if (fuelList.isEmpty) {
            continue;
          }
          final appearance = await _getFuelAppearance(fuelList, fuels[i].fuelLocation.isOpenNow);
          fuels[i] = fuels[i].copyWith(
            fuelLocation: fuels[i].fuelLocation.copyWith(locationAppearance: base64Encode(appearance.$2)),
          );
          await _addUnClusteredImageToMap(appearance.$1, appearance.$2);
        }
      }
      await _setLocations([...chargers, ...fuels]);
      emit(state.copyWith(getLocationsFromRemoteStatus: FormzSubmissionStatus.success));
      chargers.clear();
      fuels.clear();
    } catch (e, stackTrace) {
      print("#GetLocations  $e\n$stackTrace");
    }
  }

  void _locationsFilteredByWorkingModes(LocationsFilteredByWorkingModes event, Emitter<MapState> emit) {
    emit(state.copyWith(selectedWorkingModes: event.workingModes));
    getSpecificTypeOfLocations(state.selectedPetrolTypes, state.selectedOtherFuelTypes);
  }

  void _locationsFilteredByFuelTypes(
    LocationsFilteredByFuelTypes event,
    Emitter<MapState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedPetrolTypes: event.petrolTypes,
        selectedOtherFuelTypes: event.otherFuelTypes,
      ),
    );
    await StorageRepository.putList(StorageKeys.filteredPetrolTypes, event.petrolTypes);
    await StorageRepository.putList(StorageKeys.filteredOtherFuelTypes, event.otherFuelTypes);
    getSpecificTypeOfLocations(state.selectedPetrolTypes, state.selectedOtherFuelTypes);
  }

  void getSpecificTypeOfLocations(List<String> petrolTypes, List<String> otherFuelTypes) {
    final containsChargers = otherFuelTypes.contains(OtherFuelTypes.chargingStations.key);
    if (petrolTypes.isEmpty && containsChargers && otherFuelTypes.length == 1) {
      add(const GetOnlyChargersEvent());
      return;
    }
    if (!containsChargers && (otherFuelTypes.isNotEmpty || petrolTypes.isNotEmpty)) {
      add(const GetOnlyFuelsEvent());
      return;
    } else {
      add(const GeLocationsEvent());
      return;
    }
  }

  void _getOnlyChargers(GetOnlyChargersEvent event, Emitter<MapState> emit) async {
    emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.inProgress));
    final result = await getChargeLocations.call(GetLocationParamEntity(
      connectorType: state.selectedConnectorTypes,
      powerType: state.selectedPowerTypes,
      locationStatuses: state.selectedStatuses,
    ));
    if (result.isRight) {
      final chargers = <MapLocationEntity>[];
      chargers.addAll(List.generate(result.right.length, (index) {
        return MapLocationEntity(
          type: LocationType.CHARGE,
          id: result.right.length,
          chargeLocation: result.right[index],
        );
      }));
      for (int i = 0; i < result.right.length; i++) {
        final appearance = await _getChargerAppearance(chargers[i].chargeLocation);
        chargers[i] = chargers[i].copyWith(
          chargeLocation: chargers[i].chargeLocation.copyWith(
                locationAppearance: base64Encode(appearance.$2),
              ),
        );
        _addUnClusteredImageToMap(appearance.$1, appearance.$2);
      }
      await _setLocations(chargers);
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.success));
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
      isOpen_24_7: state.selectedWorkingModes.contains(WorkingModeEnum.open_24_7.key),
      isOpenNow: state.selectedWorkingModes.contains(WorkingModeEnum.open.key),
      facilities: state.selectedFacilities,
    ));
    if (result.isRight) {
      final fuels = <MapLocationEntity>[];
      fuels.addAll(List.generate(result.right.length, (index) {
        return MapLocationEntity(
          type: LocationType.FUEL,
          id: result.right.length,
          fuelLocation: result.right[index],
        );
      }));
      for (int i = 0; i < result.right.length; i++) {
        final fuelList = MyFunctions.getFuelList(fuels[i].fuelLocation.fuels);
        final appearance = await _getFuelAppearance(fuelList, fuels[i].fuelLocation.isOpenNow);
        if (fuelList.isEmpty) {
          continue;
        }
        fuels[i] = fuels[i].copyWith(
          fuelLocation: fuels[i].fuelLocation.copyWith(
                locationAppearance: base64Encode(appearance.$2),
              ),
        );
        _addUnClusteredImageToMap(appearance.$1, appearance.$2);
      }
      await _setLocations(fuels);
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.success));
    } else {
      emit(state.copyWith(getLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _locationsFilteredByFacilities(LocationsFilteredByFacilities event, Emitter<MapState> emit) {
    emit(state.copyWith(selectedFacilities: event.facilities));
    getSpecificTypeOfLocations(state.selectedPetrolTypes, state.selectedOtherFuelTypes);
  }

  void _locationsFiltered(LocationsFiltered event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      selectedConnectorTypes: event.connectorTypes,
      selectedPowerTypes: event.powerTypes,
      selectedStatuses: event.locationStatuses,
      selectedPetrolTypes: event.petrolTypes,
      selectedOtherFuelTypes: event.otherFuelTypes,
    ));
    getSpecificTypeOfLocations(state.selectedPetrolTypes, state.selectedOtherFuelTypes);
  }

  Future<void> clearMapLayers() async {
    await Future.wait([
      mapController.clearSymbols(),
      mapController.removeLayer('cluster-count'),
      mapController.removeLayer('clusters'),
      mapController.removeLayer('clusters'),
      mapController.removeLayer('unclustered-point'),
      mapController.removeSource("earthquakes")
    ]);
  }

  Future<void> _addUnClusteredImageToMap(String id, Uint8List appearance) async {
    await _addSingleImageToMap(id, appearance);
  }

  Set<String> addedImageIds = {};

  Future<void> _addSingleImageToMap(String id, Uint8List image) async {
    if (!addedImageIds.contains(id)) {
      await mapController.addImage(id, image);
      addedImageIds.add(id);
    }
  }

  bool chargerPinBuiltOnce = false;

  Future<(String key, Uint8List appearence)> _getChargerAppearance(ChargeLocationEntity location) async {
    final chargerPinKey = MyFunctions.getChargerPinKey(location);
    final savedAppearance = await pinImagesDbHelper.getPinImageByKey(chargerPinKey);
    if (savedAppearance != null) {
      return (chargerPinKey, base64Decode(savedAppearance['location_appearance']));
    }
    final pinWidget = ChargeLocationPinWidget(
      statuses: List<ConnectorStatus>.generate(
        location.connectorsStatus.length,
        (index) => ConnectorStatus.fromString(
          location.connectorsStatus[index],
        ),
      ),
    );
    if (!chargerPinBuiltOnce) {
      chargerPinBuiltOnce = true;
      final a = await MyFunctions.createImageFromWidget(pinWidget);
    }
    final newAppearance = await MyFunctions.createImageFromWidget(pinWidget);
    await pinImagesDbHelper.addPinImage(chargerPinKey, base64Encode(newAppearance!));
    return (chargerPinKey, newAppearance);
  }

  bool petrolPinBuiltOnce = false;
  bool gasPinBuiltOnce = false;
  bool dieselPinBuiltOnce = false;

  Future<(String key, Uint8List appearance)> _getFuelAppearance(List<Map<String, FuelEntity>> fuels, bool isOpen) async {
    final fuelPinKey = MyFunctions.getFuelPinKey(fuels, isOpen);
    final savedAppearance = await pinImagesDbHelper.getPinImageByKey(fuelPinKey);
    if (savedAppearance != null) {
      return (fuelPinKey, base64Decode(savedAppearance['location_appearance']));
    }
    final pinWidget = FuelLocationCollectionPin(
      isOpen: isOpen,
      fuelList: fuels,
    );
    final fuelType = fuels.first.keys.first;
    if (fuelType == 'petrol' && !petrolPinBuiltOnce) {
      petrolPinBuiltOnce = true;
      final a = await MyFunctions.createImageFromWidget(pinWidget);
    } else if ((fuelType == 'propane' || fuelType == 'methane') && !gasPinBuiltOnce) {
      gasPinBuiltOnce = true;
      final a = await MyFunctions.createImageFromWidget(pinWidget);
    } else if (fuelType == 'diesel' && !dieselPinBuiltOnce) {
      dieselPinBuiltOnce = true;
      final a = await MyFunctions.createImageFromWidget(pinWidget);
    }
    final newAppearance = await MyFunctions.createImageFromWidget(pinWidget);
    await pinImagesDbHelper.addPinImage(fuelPinKey, base64Encode(newAppearance!));
    return (fuelPinKey, newAppearance);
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

  Future<bool> _isSamePosition(LatLng position) async {
    final cameraState = mapController.cameraPosition;
    final center = cameraState?.target;
    final zoomLevel = cameraState?.zoom;
    final isSameLat = center?.latitude.toStringAsFixed(6) == position.latitude.toStringAsFixed(6);
    final isSameLong = center?.longitude.toStringAsFixed(6) == position.longitude.toStringAsFixed(6);
    final isSameZoom = zoomLevel == 18;
    return isSameLat && isSameLong && isSameZoom;
  }

  EventTransformer<MyEvent> debounce<MyEvent>(Duration duration) {
    return (events, mapper) {
      return events.debounceTime(duration).flatMap(mapper);
    };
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
