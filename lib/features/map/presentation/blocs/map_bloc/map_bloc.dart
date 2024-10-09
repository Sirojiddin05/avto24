import 'dart:convert';
import 'dart:math';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:i_watt_app/features/profile/presentation/widgets/car_on_map_sheet.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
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
      MapboxOptions.setAccessToken(result.right);
      await StorageRepository.putString(StorageKeys.mapBoxApiKey, StorageKeys.mapBoxApiKey);
    } else {
      final apiKey = StorageRepository.getString(StorageKeys.mapBoxApiKey);
      MapboxOptions.setAccessToken(apiKey);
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
    _removeMapBoxUiElements();
    final lastLat = StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final lastLong = StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    if (lastLat != -1 && lastLong != -1) add(MapCameraMovedEvent(lastLat, lastLong, 14));
    context = event.context;
    emit(state.copyWith(isMapInitialized: true));
    // mapController.setOnMapTapListener(_mapTapListener);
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
    // final cameraState = await mapController.getCameraState();
    // final options = cameraState.cameraOptionsFromState();
    // mapController.easeTo(
    //   options.copyWith(zoom: cameraState.zoom + 1),
    //   MapAnimationOptions(duration: AppConstants.animationDuration.inMilliseconds),
    // );
    final cameraState = mapController.cameraPosition;
    mapController.moveCamera(CameraUpdate.zoomIn());
  }

  void _zoomOut(ZoomOutEvent event, Emitter<MapState> emit) async {
    // final cameraState = await mapController.getCameraState();
    // final options = cameraState.cameraOptionsFromState();
    // mapController.easeTo(
    //   options.copyWith(zoom: cameraState.zoom - 1),
    //   MapAnimationOptions(duration: AppConstants.animationDuration.inMilliseconds),
    // );
    final cameraState = mapController.cameraPosition;
    mapController.moveCamera(CameraUpdate.zoomOut());
  }

  void _setMapStyle(MapStyleSetEvent event, Emitter<MapState> emit) async {
    final style = event.mapStyle;
    final styleUri = style.styleUrl;
    // await mapController.loadStyleURI(styleUri);
    _setLocations();
    // _setUserLocationObject(state.userCurrentLat, state.userCurrentLong);
  }

  void _setLocations() async {
    // final clusterLayerExists = await mapController.style.styleLayerExists("clusters");
    // final clusterCountLayerExists = await mapController.style.styleLayerExists("cluster-count");
    // final unClusteredLayerExists = await mapController.style.styleLayerExists("unclustered-point");
    // final sourceExists = await mapController.style.styleSourceExists("earthquakes");
    // if (clusterLayerExists || clusterCountLayerExists || unClusteredLayerExists && sourceExists) {
    //   await mapController.style.removeStyleLayer("clusters");
    //   await mapController.style.removeStyleLayer("cluster-count");
    //   await mapController.style.removeStyleLayer("unclustered-point");
    //   await mapController.style.removeStyleSource("earthquakes");
    // } else {
    //   _addImagesToMap();
    // }
    // await mapController.style.styleSourceExists("earthquakes").then((value) async {
    //   if (!value) {
    //     final source = jsonEncode(MapSources.clusterSource(locations));
    //     mapController.style.addStyleSource("earthquakes", source);
    //   }
    // });
    // await mapController.style.styleLayerExists("clusters").then((value) async {
    //   if (!value) {
    //     final layer = jsonEncode(MapSources.clusterLayer);
    //     await mapController.style.addStyleLayer(layer, null);
    //     final clusterCountLayer = jsonEncode(MapSources.clusterCountLayer);
    //     await mapController.style.addStyleLayer(clusterCountLayer, null);
    //     final unClusteredLayer = jsonEncode(MapSources.unClusteredLayer);
    //     await mapController.style.addStyleLayer(unClusteredLayer, null);
    //   }
    // });
    // final clusterCountLayerExists = await mapController.style.styleLayerExists("cluster-count");
    // final unClusteredLayerExists = await mapController.style.styleLayerExists("unclustered-point");
    // final sourceExists = await mapController.style.styleSourceExists("earthquakes");
    // if (clusterLayerExists || clusterCountLayerExists || unClusteredLayerExists && sourceExists) {
    await mapController.removeSource("clusters");
    await mapController.removeSource("cluster-count");
    await mapController.removeSource("unclustered-point");
    await mapController.removeSource("earthquakes");
    // } else {
    _addImagesToMap();
    // }
    final source = MapSources.clusterSource(locations);
    mapController.addSource("earthquakes", GeojsonSourceProperties.fromJson(source));
    final layer = jsonEncode(MapSources.clusterLayer);
    await mapController.addLayer('earthquakes', 'clusters', SymbolLayerProperties.fromJson(MapSources.clusterLayer));
    final clusterCountLayer = jsonEncode(MapSources.clusterCountLayer);
    await mapController.addLayer('earthquakes', 'cluster-count', SymbolLayerProperties.fromJson(MapSources.clusterCountLayer));
    final unClusteredLayer = jsonEncode(MapSources.unClusteredLayer);
    await mapController.addLayer('earthquakes', 'unclustered-point', SymbolLayerProperties.fromJson(MapSources.unClusteredLayer));
  }

  void _removeMapBoxUiElements() async {
    // await mapController.compass.updateSettings(CompassSettings(enabled: false));
    // await mapController.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
    // await mapController.logo.updateSettings(LogoSettings(enabled: false));
  }

  void _moveMapCamera(MapCameraMovedEvent event, Emitter<MapState> emit) async {
    // final lat = event.lat;
    // final long = event.long;
    // final zoom = event.zoom;
    // final cameraState = await mapController.getCameraState();
    // final options = cameraState.cameraOptionsFromState();
    // final newOptions = options.copyWith(
    //   center: options.center?.copyWith(latitude: lat, longitude: long),
    //   zoom: zoom,
    // );
    // await mapController.flyTo(
    //   newOptions,
    //   MapAnimationOptions(duration: 400),
    // );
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

  void _mapTapListener(MapContentGestureContext ctx) async {
    // final renderedQueryGeometry = RenderedQueryGeometry.decode([ctx.touchPosition.encode().toString(), 1]);
    // final renderQueryOptions = RenderedQueryOptions.decode([
    //   ['unclustered-point', 'clusters', 'user-location-layer'],
    //   null
    // ]);
    // final features = await mapController.queryRenderedFeatures(renderedQueryGeometry, renderQueryOptions);
    // if (features.isEmpty) return;
    // final feature = features.first;
    // if (feature == null) return;
    // final isCluster = feature.layers.contains('clusters');
    // if (isCluster) {
    //   _handleClusterTap(feature.queriedFeature.source, feature.queriedFeature.feature);
    //   return;
    // }
    // final isUnClusteredPoint = feature.layers.contains('unclustered-point');
    // if (isUnClusteredPoint) {
    //   final properties = feature.queriedFeature.feature['properties'] as Map;
    //   final geometry = feature.queriedFeature.feature['geometry'] as Map;
    //   _handlePointTap(
    //     properties['id'] as int,
    //     geometry['coordinates'][1] as double,
    //     geometry['coordinates'][0] as double,
    //   );
    //   return;
    // }
    // final isUserLocation = feature.layers.contains('user-location-layer');
    // if (isUserLocation) {
    //   _handleUserLocationTap();
    // }
  }

  void _handleClusterTap(String source, Map<String?, Object?> feature) async {
    // final children = await mapController.getGeoJsonClusterChildren(source, feature);
    // if (children.featureCollection == null) return;
    // final points = List<Position>.generate(children.featureCollection!.length, (index) {
    //   final feature = children.featureCollection![index] as Map<String?, Object?>;
    //   final coordinates = (feature['geometry'] as Map)['coordinates'] as List;
    //   return Position(coordinates[0] as double, coordinates[1] as double);
    // });
    // final point = _getAveragePointOfClusterPoints(points);
    // final distance = _getDistanceBetweenClusterMarkers(points);
    // final neededZoom = _determineZoomLevel(distance).toDouble();
    // add(MapCameraMovedEvent(point.lat.toDouble(), point.lng.toDouble(), neededZoom));
  }

  void _handlePointTap(int id, double lat, double lng) async {
    add(MapCameraMovedEvent(lat, lng, 18));
    add(const SetLocationSingleOpened(isOpened: true));
    await showLocationSingle(context, locationMap[id]!);
    add(const SetLocationSingleOpened(isOpened: false));
  }

  void _handleUserLocationTap() async {
    final isSamePosition = await _isSamePosition(Position(state.userCurrentLong, state.userCurrentLat));
    if (isSamePosition) {
      showCarOnMapSheet(context);
    } else {
      add(MapCameraMovedEvent(state.userCurrentLat, state.userCurrentLong, 16));
    }
  }

  void _addImagesToMap() async {
    final clusterImage = await rootBundle.load(AppImages.clusterMark);
    final imageData = clusterImage.buffer.asUint8List();
    final parsedCluster = await decodeImageFromList(imageData);
    _addSingleImageToMap('cluster-icon', MbxImage(width: parsedCluster.width, height: parsedCluster.height, data: imageData));
    for (var location in locations) {
      final id = 'unclustered-point-${location.id}';
      final imageData = base64Decode(location.locationAppearance);
      final parsedImage = await decodeImageFromList(imageData);
      _addSingleImageToMap(id, MbxImage(width: parsedImage.width, height: parsedImage.height, data: imageData));
      locationMap.putIfAbsent(location.id, () => location);
    }
  }

  void _addSingleImageToMap(String id, MbxImage image) async {
    try {
      // await mapController.style.addStyleImage(id, 1, image, false, [], [], null);
      mapController.addImage(id, image.data);
    } catch (e) {
      print('_addSingleImageToMap $e');
    }
  }

  Future<bool> _isSamePosition(Position position) async {
    // final cameraState = await mapController.getCameraState();
    // final center = cameraState.center.coordinates;
    // final zoomLevel = cameraState.zoom;
    // final isSameLat = center.lat.toStringAsFixed(6) == position.lat.toStringAsFixed(6);
    // final isSameLong = center.lng.toStringAsFixed(6) == position.lng.toStringAsFixed(6);
    // final isSameZoom = zoomLevel == 16;
    // return isSameLat && isSameLong && isSameZoom;
    return true;
  }

  int _determineZoomLevel(double distance, {double maxZoom = 14}) {
    const double scale = 1200;
    const double base = 2;
    double zoomLevel = maxZoom - log(distance / scale) / log(base);
    return zoomLevel.toInt();
  }

  double _getDistanceBetweenClusterMarkers(List<Position> points) {
    double maxDistance = 0;
    for (int i = 0; i < points.length; i++) {
      for (int j = i + 1; j < points.length; j++) {
        final firstPoint = points[i];
        final secondPoint = points[j];
        double distance = getDistanceBetweenTwoPoints(firstPoint, secondPoint);
        if (distance > maxDistance) {
          maxDistance = distance;
        }
      }
    }
    return maxDistance;
  }

  static double getDistanceBetweenTwoPoints(Position start, Position end) {
    double startLatitude = start.lat.toDouble();
    double startLongitude = start.lng.toDouble();
    double endLatitude = end.lat.toDouble();
    double endLongitude = end.lng.toDouble();
    var earthRadius = 6378137.0;
    var dLat = _toRadians(endLatitude - startLatitude);
    var dLon = _toRadians(endLongitude - startLongitude);
    var a = pow(sin(dLat / 2), 2) + pow(sin(dLon / 2), 2) * cos(_toRadians(startLatitude)) * cos(_toRadians(endLatitude));
    var c = 2 * asin(sqrt(a));
    return earthRadius * c;
  }

  static _toRadians(double degree) {
    return degree * pi / 180;
  }

  Position _getAveragePointOfClusterPoints(List<Position> points) {
    double averageLongitude = points.map((e) => e.lng).reduce((a, b) => a + b) / points.length;
    double averageLatitude = points.map((e) => e.lat).reduce((a, b) => a + b) / points.length;
    return Position(averageLongitude, averageLatitude);
  }

  EventTransformer<MyEvent> debounce<MyEvent>(Duration duration) {
    return (events, mapper) {
      return events.debounceTime(duration).flatMap(mapper);
    };
  }
}
