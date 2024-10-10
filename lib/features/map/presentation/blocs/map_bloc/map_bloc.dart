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
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/enums/car_on_map.dart';
import 'package:i_watt_app/core/util/enums/map_styles_enum.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_map_box_api_key_usecase.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:rxdart/rxdart.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final GetMapBoxApiKeyUseCase getMapBoxApiKeyUseCase;
  late final MapLibreMapController mapController;
  late final BuildContext context;
  List<ChargeLocationEntity> locations = [];
  Map<int, ChargeLocationEntity> locationMap = {};

  MapBloc(this.getMapBoxApiKeyUseCase) : super(const MapState()) {
    on<GetMapBoxApiKeyEvent>(_getMapBoxApiKey);
    add(const GetMapBoxApiKeyEvent());
    on<InitializeMapControllerEvent>(_initializeController);
    on<ZoomInEvent>(_zoomIn, transformer: droppable());
    on<ZoomOutEvent>(_zoomOut, transformer: droppable());
    on<ChangeLuminosityStateEvent>(_changeLuminosityState, transformer: droppable());
    on<SetCarOnMapEvent>(_setCarOnMap);
    on<SetPresentPlaceMarks>(_setPresentPlaceMarks);
    on<CameraMovedEvent>(_cameraMoved);
    on<SetLocationSingleOpened>(_setLocationSingleOpened);
    on<MapStyleSetEvent>(_setMapStyle);
    on<MapCameraMovedEvent>(_moveMapCamera);
    on<SetUserLocationEvent>(_setUserLocationEvent);
  }

  void _getMapBoxApiKey(GetMapBoxApiKeyEvent event, Emitter<MapState> emit) async {
    final result = await getMapBoxApiKeyUseCase(NoParams());
    if (result.isRight) {
      // MapboxOptions.setAccessToken(result.right);
      await StorageRepository.putString(StorageKeys.mapBoxApiKey, StorageKeys.mapBoxApiKey);
    } else {
      final apiKey = StorageRepository.getString(StorageKeys.mapBoxApiKey);
      // MapboxOptions.setAccessToken(apiKey);
    }
  }

  void _setUserLocationEvent(SetUserLocationEvent event, Emitter<MapState> emit) async {
    final lat = event.lat;
    final long = event.long;
    if (state.userCurrentLat != event.lat || state.userCurrentLong != event.long) _setUserLocationObject(lat, long);
    emit(state.copyWith(userCurrentLat: lat, userCurrentLong: long));
    add(MapCameraMovedEvent(lat, long, 16));
  }

  void _initializeController(InitializeMapControllerEvent event, Emitter<MapState> emit) async {
    mapController = event.mapController;
    final lastLat = StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final lastLong = StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    if (lastLat != -1 && lastLong != -1) add(MapCameraMovedEvent(lastLat, lastLong, 14));
    context = event.context;
    emit(state.copyWith(isMapInitialized: true));
    mapController.onFeatureTapped.add(_onFeatureTapped);
  }

  void _onFeatureTapped(dynamic id, Point<double> point, LatLng coordinates) async {
    final res = await mapController.queryRenderedFeatures(point, ['clusters', 'unclustered-point'], null);
    if (res.isNotEmpty && res.first['properties'].containsKey('cluster')) {
      final lat = res.first['geometry']['coordinates'][1];
      final long = res.first['geometry']['coordinates'][0];
      final pointCount = res.first['properties']['point_count'];
      final coordinates = LatLng(lat, long);
      _handleClusterTap(coordinates, pointCount);
    } else {
      final pointId = res.first['properties']['id'];
      final lat = res.first['geometry']['coordinates'][1];
      final long = res.first['geometry']['coordinates'][0];
      _handlePointTap(pointId, lat, long);
    }
  }

  void _setCarOnMap(SetCarOnMapEvent event, Emitter<MapState> emit) async {
    if (state.userCurrentLat == -1 || state.userCurrentLong == -1) return;
    _setUserLocationObject(state.userCurrentLat, state.userCurrentLong);
  }

  void _setLocationSingleOpened(SetLocationSingleOpened event, Emitter<MapState> emit) {
    emit(state.copyWith(locationSingleOpened: event.isOpened));
  }

  void _setPresentPlaceMarks(SetPresentPlaceMarks event, Emitter<MapState> emit) async {
    locations = event.locations;
    _setLocations();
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
    mapController.animateCamera(CameraUpdate.zoomIn(), duration: AppConstants.animationDuration);
  }

  void _zoomOut(ZoomOutEvent event, Emitter<MapState> emit) async {
    mapController.animateCamera(CameraUpdate.zoomOut(), duration: AppConstants.animationDuration);
  }

  void _setMapStyle(MapStyleSetEvent event, Emitter<MapState> emit) async {
    final style = event.mapStyle;
    final styleUri = style.styleUrl;
    // await mapController.loadStyleURI(styleUri);
    _setLocations();
    // _setUserLocationObject(state.userCurrentLat, state.userCurrentLong);
  }

  void _setLocations() async {
    print('_setLocations');

    await mapController.removeSource("earthquakes");
    await mapController.removeSource("clusters");
    await mapController.removeSource("cluster-count");
    await mapController.removeSource("unclustered-point");
    _addImagesToMap();

    final source = MapSources.clusterSource(locations);
    mapController.addSource("earthquakes", GeojsonSourceProperties.fromJson(source));
    final unClusteredLayer = jsonEncode(MapSources.unClusteredLayer);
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

    final layer = jsonEncode(MapSources.clusterLayer);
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
    final clusterCountLayer = jsonEncode(MapSources.clusterCountLayer);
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
    mapController.animateCamera(CameraUpdate.newCameraPosition(newCameraPosition));
  }

  void _setUserLocationObject(double latitude, double longitude) async {
    // await mapController.style.styleLayerExists("user-location-layer").then((value) async {
    //   if (value) {
    //     await mapController.style.removeStyleLayer('user-location-layer');
    //   }
    // });
    // await mapController.style.styleSourceExists("user-location").then((value) async {
    //   if (value) {
    //     await mapController.style.removeStyleSource("user-location");
    //   }
    // });
    // await mapController.style.hasStyleImage("user-location").then((value) async {
    //   if (value) {
    //     await mapController.style.removeStyleImage('user-location');
    //   }
    // });
    // final imagePath = CarOnMap.defineType(StorageRepository.getString(StorageKeys.carOnMap)).imageOnMap;
    // final image = await rootBundle.load(imagePath);
    // final uInt = image.buffer.asUint8List();
    // final parsedImage = await decodeImageFromList(uInt);
    // _addSingleImageToMap('user-location', MbxImage(width: parsedImage.width, height: parsedImage.height, data: uInt));
    // final source = jsonEncode(MapSources.userLocationSource(latitude, longitude));
    // await mapController.style.addStyleSource("user-location", source);
    // final layer = jsonEncode(MapSources.userLocationLayer);
    // await mapController.style.addStyleLayer(layer, null);
  }

  void _handleClusterTap(LatLng coors, int featureCount) async {
    final zoom = _determineZoomLevel(featureCount);
    add(MapCameraMovedEvent(coors.latitude, coors.longitude, zoom));
  }

  void _handlePointTap(int id, double lat, double lng) async {
    print('_handlePointTap');
    add(MapCameraMovedEvent(lat, lng, 18));
    add(const SetLocationSingleOpened(isOpened: true));
    await showLocationSingle(context, locationMap[id]!);
    add(const SetLocationSingleOpened(isOpened: false));
  }

  // void _handleUserLocationTap() async {
  //   final isSamePosition = await _isSamePosition(Position(state.userCurrentLong, state.userCurrentLat));
  //   if (isSamePosition) {
  //     showCarOnMapSheet(context);
  //   } else {
  //     add(MapCameraMovedEvent(state.userCurrentLat, state.userCurrentLong, 16));
  //   }
  // }

  void _addImagesToMap() async {
    final clusterImage = await rootBundle.load(AppImages.clusterMark);
    final imageData = clusterImage.buffer.asUint8List();
    final parsedCluster = await decodeImageFromList(imageData);
    _addSingleImageToMap('cluster-icon', imageData);
    for (var location in locations) {
      final id = 'unclustered-point-${location.id}';
      final imageData = base64Decode(location.locationAppearance);
      final parsedImage = await decodeImageFromList(imageData);
      _addSingleImageToMap(id, imageData);
      locationMap.putIfAbsent(location.id, () => location);
    }
  }

  void _addSingleImageToMap(String id, Uint8List image) async {
    mapController.addImage(id, image);
  }

  // Future<bool> _isSamePosition(Position position) async {
  // final cameraState = await mapController.getCameraState();
  // final center = cameraState.center.coordinates;
  // final zoomLevel = cameraState.zoom;
  // final isSameLat = center.lat.toStringAsFixed(6) == position.lat.toStringAsFixed(6);
  // final isSameLong = center.lng.toStringAsFixed(6) == position.lng.toStringAsFixed(6);
  // final isSameZoom = zoomLevel == 16;
  // return isSameLat && isSameLong && isSameZoom;
  //   return true;
  // }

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
