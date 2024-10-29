import 'dart:convert';
import 'dart:math';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/config/map_sources.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/enums/car_on_map.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/fuel_location_single_sheet.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/location_entity.dart';
import 'package:i_watt_app/features/profile/presentation/widgets/car_on_map_sheet.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:rxdart/rxdart.dart';

part 'map_event.dart';

part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  late final MapLibreMapController mapController;
  late final BuildContext context;

  MapBloc() : super(const MapState()) {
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
  }

  void _onFeatureTapped(
      dynamic id, Point<double> point, LatLng coordinates) async {
    final res = await mapController.queryRenderedFeatures(
        point, ['clusters', 'unclustered-point', 'user-location-layer'], null);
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
      print('handled ${res.first['properties']['location-data']}');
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
      if(event.fuelLocations[index].id==3315){
        print('generating 3315');
      }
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
    mapController.animateCamera(CameraUpdate.zoomIn(),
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

    final source = MapSources.clusterSource(locations);
    mapController.addSource(
        "earthquakes", GeojsonSourceProperties.fromJson(source));
    await mapController.addSymbolLayer(
      'earthquakes',
      'unclustered-point',
      SymbolLayerProperties.fromJson(
        {
          "icon-image": ["get", "icon"],
          "icon-anchor": ["get", "anchor"],
          "icon-size": 1,
          "visible": true,
          "icon-allow-overlap": true,
          "icon-ignore-placement": true,
        },
      ),
    );
    await mapController.addSymbolLayer(
      'earthquakes',
      'clusters',
      SymbolLayerProperties.fromJson(
        {
          "icon-image": "cluster-icon", // Use the custom cluster image
          "icon-size": [
            "step",
            ["get", "point_count"],
            1, // Default size for small clusters
            9,
            1.25, // Default size for small clusters
            99, // If point_count is greater than 10
            1.5, // Icon size for medium clusters
            1000, // If point_count is greater than 50
            1.5 // Icon size for large clusters
          ],
          "visible": true,
          "icon-allow-overlap": true,
          "icon-ignore-placement": true,
        },
      ),
    );
    await mapController.addSymbolLayer(
      'earthquakes',
      'cluster-count',
      SymbolLayerProperties.fromJson(
        {
          "text-field": ["get", "point_count"],
          "text-size": 14,
          "text-anchor": "center",
          "text-allow-overlap": true,
          "text-ignore-placement": true,
          "visible": true,
        },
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
    final source = MapSources.userLocationSource(latitude, longitude);
    await mapController.addSource(
        'user-location', GeojsonSourceProperties.fromJson(source));
    await mapController.addSymbolLayer(
      'user-location',
      'user-location-layer',
      SymbolLayerProperties.fromJson(
        {
          "icon-image": "user-location",
          "icon-size": 1,
          "icon-anchor": "center",
          "icon-allow-overlap": true,
          "icon-ignore-placement": true,
        },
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

  @override
  Future<void> close() {
    mapController.onFeatureTapped.remove(_onFeatureTapped);
    mapController.dispose();
    return super.close();
  }
}
