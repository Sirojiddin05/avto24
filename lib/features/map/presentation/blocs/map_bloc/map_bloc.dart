import 'dart:convert';
import 'dart:math';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:geolocator/geolocator.dart' as locator;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/enums/car_on_map.dart';
import 'package:i_watt_app/core/util/enums/location_permission_status.dart';
import 'package:i_watt_app/core/util/extensions/map_camera_options_extension.dart';
import 'package:i_watt_app/core/util/extensions/map_camera_state_extension.dart';
import 'package:i_watt_app/core/util/extensions/map_point_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/cluste_entity.dart';
import 'package:i_watt_app/features/profile/presentation/widgets/car_on_map_sheet.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:rxdart/rxdart.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  late final MapboxMap mapController;
  late final BuildContext context;
  PointAnnotationManager? pointAnnotationManager;
  List<ChargeLocationEntity> locations = [];
  Map<int, ChargeLocationEntity> locationMap = {};

  MapBloc() : super(const MapState()) {
    on<RequestLocationAccess>(_requestLocationAccess);
    on<CheckIfSettingsTriggered>(_checkIfSettingsTriggered);
    on<SetLocationAccessStateEvent>(_setLocationAccessState);
    on<SetMyPositionEvent>(_setMyPosition, transformer: droppable());
    on<InitializeMapControllerEvent>(_initializeController);
    on<ZoomInEvent>(_zoomIn, transformer: droppable());
    on<ZoomOutEvent>(_zoomOut, transformer: droppable());
    on<ChangeLuminosityStateEvent>(_changeLuminosityState, transformer: droppable());
    on<SetCarOnMapEvent>(_setCarOnMap);
    on<SetPresentPlaceMarks>(_setPresentPlaceMarks);
    on<CameraMovedEvent>(_cameraMoved);
    on<SetLocationSingleOpened>(_setLocationSingleOpened);
  }

  void _initializeController(InitializeMapControllerEvent event, Emitter<MapState> emit) async {
    mapController = event.mapController;
    _removeMapBoxUiElements();
    final lastLat = StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final lastLong = StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    if (lastLat != -1 && lastLong != -1) _moveMapCamera(lastLat, lastLong, 14);
    context = event.context;
    emit(state.copyWith(isMapInitialized: true));
    mapController.setOnMapTapListener(_mapTapListener);
  }

  void _setMyPosition(SetMyPositionEvent event, Emitter<MapState> emit) async {
    emit(state.copyWith(userLocationAccessingStatus: FormzSubmissionStatus.inProgress));
    final locationStatus = await MyFunctions.getWhetherPermissionGranted();
    if (!locationStatus.isPermissionGranted) {
      add(SetLocationAccessStateEvent(status: locationStatus));
      return;
    }
    final value = await MyFunctions.getCurrentLocation();
    if (value == null) return;
    if (value.latitude != state.userCurrentLat || value.longitude != state.userCurrentLong || event.forceSet) {
      await StorageRepository.putDouble(StorageKeys.latitude, value.latitude);
      await StorageRepository.putDouble(StorageKeys.longitude, value.longitude);
      _setUserLocationObject(value.latitude, value.longitude);
      emit(state.copyWith(
        userLocationAccessingStatus: FormzSubmissionStatus.success,
        userCurrentLat: value.latitude,
        userCurrentLong: value.longitude,
        locationAccessStatus: LocationPermissionStatus.permissionGranted,
      ));
    } else {
      emit(state.copyWith(userLocationAccessingStatus: FormzSubmissionStatus.success));
    }
    _moveMapCamera(value.latitude, value.longitude, 16);
    add(const ChangeLuminosityStateEvent(hasLuminosity: false));
  }

  void _setCarOnMap(SetCarOnMapEvent event, Emitter<MapState> emit) async {
    if (state.locationAccessStatus.isPermissionGranted) {
      // final position = LatLng(state.userCurrentLat, state.userCurrentLong);
      // final newMarker = await MyFunctions.getMyIcon(
      //   context: context,
      //   value: position,
      //   onObjectTap: () async {
      //     final isSame = await _isSamePosition(position);
      //     if (isSame) {
      //       showCarOnMapSheet(context);
      //     } else {
      //       _moveMapCamera(position.latitude, position.longitude, 16);
      //     }
      //   },
      //   userIcon: CarOnMap.defineType(StorageRepository.getString(StorageKeys.carOnMap)).imageOnMap,
      // );
    }
  }

  void _setLocationAccessState(SetLocationAccessStateEvent event, Emitter<MapState> emit) {
    emit(
      state.copyWith(
        userLocationAccessingStatus: FormzSubmissionStatus.failure,
        locationAccessStatus: event.status,
      ),
    );
  }

  void _setLocationSingleOpened(SetLocationSingleOpened event, Emitter<MapState> emit) {
    emit(state.copyWith(locationSingleOpened: event.isOpened));
  }

  void _setPresentPlaceMarks(SetPresentPlaceMarks event, Emitter<MapState> emit) async {
    locations = event.locations;
    final clusterLayerExists = await mapController.style.styleLayerExists("clusters");
    final clusterCountLayerExists = await mapController.style.styleLayerExists("cluster-count");
    final unClusteredLayerExists = await mapController.style.styleLayerExists("unclustered-point");
    final sourceExists = await mapController.style.styleSourceExists("earthquakes");
    if (clusterLayerExists && clusterCountLayerExists && unClusteredLayerExists && sourceExists) {
      await mapController.style.removeStyleLayer("clusters");
      await mapController.style.removeStyleLayer("cluster-count");
      await mapController.style.removeStyleLayer("unclustered-point");
      await mapController.style.removeStyleSource("earthquakes");
    } else {
      _addImagesToMap();
    }
    await mapController.style.styleSourceExists("earthquakes").then((value) async {
      if (!value) {
        final source = await _getClusterSource();
        mapController.style.addStyleSource("earthquakes", source);
      }
    });
    await mapController.style.styleLayerExists("clusters").then((value) async {
      if (!value) {
        final layer = _getClusterLayer();
        await mapController.style.addStyleLayer(layer, null);
        final clusterCountLayer = _getClusterCount();
        await mapController.style.addStyleLayer(clusterCountLayer, null);
        final unClusteredLayer = _getUnClusteredLayer();
        await mapController.style.addStyleLayer(unClusteredLayer, null);
      }
    });
  }

  void _checkIfSettingsTriggered(CheckIfSettingsTriggered event, Emitter<MapState> emit) async {
    if (state.locationSettingsTriggered) {
      emit(state.copyWith(locationSettingsTriggered: false));
      add(const SetMyPositionEvent());
    }
  }

  void _requestLocationAccess(RequestLocationAccess event, Emitter<MapState> emit) async {
    if (state.locationAccessStatus.isLocationServiceDisabled) {
      emit(state.copyWith(locationSettingsTriggered: true));
      await locator.Geolocator.openLocationSettings();
    } else if (state.locationAccessStatus.isPermissionDenied) {
      emit(state.copyWith(locationSettingsTriggered: true));
      await locator.Geolocator.openAppSettings();
    } else {
      add(const SetMyPositionEvent());
    }
  }

  void _changeLuminosityState(ChangeLuminosityStateEvent event, Emitter<MapState> emit) async {
    if (state.hasLuminosity == event.hasLuminosity) return;
    final hasLocationAccess = state.locationAccessStatus.isPermissionGranted;
    if (event.hasLuminosity) {
      if (hasLocationAccess) return;
      emit(state.copyWith(hasLuminosity: true));
      mapController.loadStyleURI(MapboxStyles.LIGHT);
      return;
    }
    emit(state.copyWith(hasLuminosity: false));
    mapController.loadStyleURI(MapboxStyles.STANDARD);
    if (hasLocationAccess) return;
    await Future.delayed(const Duration(seconds: 10));
    add(const ChangeLuminosityStateEvent(hasLuminosity: true));
  }

  void _cameraMoved(CameraMovedEvent event, Emitter<MapState> emit) async {
    add(const ChangeLuminosityStateEvent(hasLuminosity: false));
  }

  void _zoomIn(ZoomInEvent event, Emitter<MapState> emit) async {
    final cameraState = await mapController.getCameraState();
    final options = cameraState.cameraOptionsFromState();
    mapController.easeTo(
      options.copyWith(zoom: cameraState.zoom + 1),
      MapAnimationOptions(duration: AppConstants.animationDuration.inMilliseconds),
    );
  }

  void _zoomOut(ZoomOutEvent event, Emitter<MapState> emit) async {
    final cameraState = await mapController.getCameraState();
    final options = cameraState.cameraOptionsFromState();
    mapController.easeTo(
      options.copyWith(zoom: cameraState.zoom - 1),
      MapAnimationOptions(duration: AppConstants.animationDuration.inMilliseconds),
    );
  }

  void _removeMapBoxUiElements() async {
    await mapController.compass.updateSettings(CompassSettings(enabled: false));
    await mapController.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
    await mapController.logo.updateSettings(LogoSettings(enabled: false));
  }

  void _moveMapCamera(double lat, double long, double zoom) async {
    final cameraState = await mapController.getCameraState();
    final options = cameraState.cameraOptionsFromState();
    final newOptions = options.copyWith(
      center: options.center?.copyWith(latitude: lat, longitude: long),
      zoom: zoom,
    );
    await mapController.flyTo(
      newOptions,
      MapAnimationOptions(duration: 400),
    );
  }

  void _setUserLocationObject(double latitude, double longitude) async {
    await mapController.style.styleLayerExists("user-location-layer").then((value) async {
      if (value) {
        await mapController.style.removeStyleLayer('user-location-layer');
      }
    });
    await mapController.style.styleSourceExists("user-location").then((value) async {
      if (value) {
        await mapController.style.removeStyleSource("user-location");
      }
    });
    await mapController.style.hasStyleImage("user-location").then((value) async {
      if (value) {
        await mapController.style.removeStyleImage('user-location');
      }
    });
    final imagePath = CarOnMap.defineType(StorageRepository.getString(StorageKeys.carOnMap)).imageOnMap;
    final image = await rootBundle.load(imagePath);
    _addSingleImageToMap('user-location', MbxImage(width: 20, height: 40, data: image.buffer.asUint8List()));
    final source = _getUserLocationSource(latitude, longitude);
    await mapController.style.addStyleSource("user-location", source);
    final layer = _getUserLocationLayerSource();
    await mapController.style.addStyleLayer(layer, null);
  }

  void _mapTapListener(MapContentGestureContext ctx) async {
    final renderedQueryGeometry = RenderedQueryGeometry.decode([ctx.touchPosition.encode().toString(), 1]);
    final renderQueryOptions = RenderedQueryOptions.decode([
      ['unclustered-point', 'clusters'],
      null
    ]);
    final features = await mapController.queryRenderedFeatures(renderedQueryGeometry, renderQueryOptions);
    if (features.isEmpty) return;
    final feature = features.first;
    if (feature == null) return;
    final isCluster = feature.layers.contains('clusters');
    if (isCluster) {
      _handleClusterTap(feature.queriedFeature.source, feature.queriedFeature.feature);
      return;
    }
    final isUnClusteredPoint = feature.layers.contains('unclustered-point');
    if (isUnClusteredPoint) {
      final properties = feature.queriedFeature.feature['properties'] as Map;
      final geometry = feature.queriedFeature.feature['geometry'] as Map;
      _handlePointTap(
        properties['id'] as int,
        geometry['coordinates'][1] as double,
        geometry['coordinates'][0] as double,
      );
      return;
    }
    final isUserLocation = feature.layers.contains('user-location-layer');
    if (isUserLocation) {
      showCarOnMapSheet(context);
    }
  }

  void _handleClusterTap(String source, Map<String?, Object?> feature) async {
    final children = await mapController.getGeoJsonClusterChildren(source, feature);
    if (children.featureCollection == null) return;
    final points = List<Position>.generate(children.featureCollection!.length, (index) {
      final feature = children.featureCollection![index] as Map<String?, Object?>;
      final coordinates = (feature['geometry'] as Map)['coordinates'] as List;
      return Position(coordinates[0] as double, coordinates[1] as double);
    });
    final point = _getAveragePointOfClusterPoints(points);
    final distance = _getDistanceBetweenClusterPlacemarks(points);
    final neededZoom = _determineZoomLevel(distance).toDouble();
    _moveMapCamera(point.lat.toDouble(), point.lng.toDouble(), neededZoom);
  }

  void _handlePointTap(int id, double lat, double lng) async {
    _moveMapCamera(lat, lng, 18);
    add(const SetLocationSingleOpened(isOpened: true));
    await showLocationSingle(context, locationMap[id]!);
    add(const SetLocationSingleOpened(isOpened: false));
  }

  void _handleUserLocationTap() async {}

  Future<bool> _isSamePosition(LatLng position) async {
    final cameraState = await mapController.getCameraState();
    final center = cameraState.center.coordinates;
    final zoomLevel = cameraState.zoom;
    final isSameLat = center.lat.toStringAsFixed(6) == position.latitude.toStringAsFixed(6);
    final isSameLong = center.lng.toStringAsFixed(6) == position.longitude.toStringAsFixed(6);
    final isSameZoom = zoomLevel == 16;
    return isSameLat && isSameLong && isSameZoom;
  }

  int _determineZoomLevel(double distance, {double maxZoom = 14}) {
    const double scale = 1000;
    const double base = 2;
    double zoomLevel = maxZoom - log(distance / scale) / log(base);
    return zoomLevel.toInt();
  }

  double _getDistanceBetweenClusterPlacemarks(List<Position> points) {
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

    var a =
        pow(sin(dLat / 2), 2) + pow(sin(dLon / 2), 2) * cos(_toRadians(startLatitude)) * cos(_toRadians(endLatitude));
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

  void _addImagesToMap() async {
    for (var location in locations) {
      final id = 'unclustered-point-${location.id}'; // Unique id for each image
      final imageData = base64Decode(location.locationAppearance);
      _addSingleImageToMap(id, MbxImage(width: 63, height: 78, data: imageData));
      locationMap.putIfAbsent(location.id, () => location);
    }
    final clusterImage = await rootBundle.load(AppImages.clusterMark);
    final imageData = clusterImage.buffer.asUint8List();
    _addSingleImageToMap('cluster-icon', MbxImage(width: 20, height: 20, data: imageData));
  }

  void _addSingleImageToMap(String id, MbxImage image) async {
    await mapController.style.addStyleImage(id, 1, image, false, [], [], null);
  }

  Future<String> _getClusterSource() async {
    final clusterSource = {
      "type": "geojson",
      "cluster": true,
      "clusterMaxZoom": 23,
      "clusterRadius": 50,
    };
    clusterSource.putIfAbsent('data', () {
      return {
        "type": "FeatureCollection",
        "crs": {
          "type": "name",
          "properties": {"name": "urn:ogc:def:crs:OGC:1.3:CRS84"}
        },
      };
    });
    final features = <Map<String, dynamic>>[];
    for (final location in locations) {
      final lat = double.tryParse(location.latitude) ?? 0;
      final long = double.tryParse(location.longitude) ?? 0;
      final newFeature = {
        "type": "Feature",
        "properties": {
          "id": location.id,
          "mag": 2.3,
          "time": 1507425650893,
          "felt": null,
          "tsunami": 0,
          "icon": "unclustered-point-${location.id}",
        },
        "geometry": {
          "type": "Point",
          "coordinates": [long, lat, 0.0]
        }
      };
      features.add(newFeature);
    }
    (clusterSource['data'] as Map<String, dynamic>).putIfAbsent('features', () => features);
    return jsonEncode(clusterSource);
  }

  String _getClusterLayer() {
    final clusterLayer = {
      "id": "clusters",
      "type": "symbol",
      "source": "earthquakes",
      "filter": ["has", "point_count"],
      "layout": {
        "icon-image": "cluster-icon", // Use the custom cluster image
        "icon-size": 0.3,
        "icon-allow-overlap": true, // Allow overlapping icons if needed
        "icon-ignore-placement": true, // Ignore placement rules to prevent hiding
      },
      "paint": {
        "icon-opacity": 1.0 // Ensure icons are fully visible
      }
    };
    return jsonEncode(clusterLayer);
  }

  String _getClusterCount() {
    final count = {
      "id": "cluster-count",
      "type": "symbol",
      "source": "earthquakes",
      "filter": ["has", "point_count"],
      "layout": {
        "text-field": "{point_count_abbreviated}",
        "text-font": ["Inter Medium", "Arial Unicode MS Bold"],
        "text-size": 12,
        "text-anchor": "center",
      }
    };
    return jsonEncode(count);
  }

  String _getUnClusteredLayer() {
    final unClusteredLayer = {
      "id": "unclustered-point",
      "type": "symbol",
      "source": "earthquakes",
      "filter": [
        "!",
        ["has", "point_count"]
      ],
      "layout": {
        "icon-image": ["get", "icon"],
        "icon-size": 0.3,
      },
      "paint": {
        "icon-opacity": 1.0,
        "icon-anchor": "bottom",
      },
    };
    return jsonEncode(unClusteredLayer);
  }

  String _getUserLocationSource(double lat, double long) {
    final userLocationSource = {
      "type": "geojson",
      "data": {
        "type": "FeatureCollection",
        "features": [
          {
            "type": "Feature",
            "geometry": {
              "type": "Point",
              "coordinates": [long, lat]
            },
            "properties": {
              "icon": "user-location",
            }
          }
        ]
      }
    };
    return jsonEncode(userLocationSource);
  }

  String _getUserLocationLayerSource() {
    final userLocation = {
      "id": "user-location-layer",
      "type": "symbol",
      "source": "user-location", // Reference the user location source
      "layout": {
        "icon-image": "user-location",
        "icon-size": 0.4,
        "icon-anchor": "center",
        "icon-allow-overlap": true,
        "icon-ignore-placement": true, // Ignore placement to always display the user icon
      },
      "minzoom": 0,
      "maxzoom": 22,
    };
    return jsonEncode(userLocation);
  }

  EventTransformer<MyEvent> debounce<MyEvent>(Duration duration) {
    return (events, mapper) {
      return events.debounceTime(duration).flatMap(mapper);
    };
  }
}

// Future<String> _getClusterSource() async {
//   final source = await rootBundle.loadString(AppJsons.clusterSource);
//   final clusterSource = jsonDecode(source) as Map<String, dynamic>;
//   print('_getClusterSource: $clusterSource');
//   print('_getClusterSource: ${clusterSource.runtimeType}');
//   print('_getClusterSource: ${clusterSource['data'].runtimeType}');
//   final features = <Map<String, dynamic>>[];
//   for (final location in locations) {
//     final lat = double.tryParse(location.latitude) ?? 0;
//     final long = double.tryParse(location.longitude) ?? 0;
//     final newFeature = {
//       "type": "Feature",
//       "properties": {
//         "id": "ak16994521",
//         "mag": 2.3,
//         "time": 1507425650893,
//         "felt": null,
//         "tsunami": 0,
//         "icon": "unclustered-point-${location.id}",
//       },
//       "geometry": {
//         "type": "Point",
//         "coordinates": [long, lat, 0.0]
//       }
//     };
//     features.add(newFeature);
//   }
//   (clusterSource['data'] as Map<String, dynamic>).putIfAbsent('features', () => features);
//   print('clusterSource: ${clusterSource['data']['features'].runtimeType}');
//   return jsonEncode(clusterSource);
// }

// Future<String> _getClusterLayer() async {
//   final clusterLayer = await rootBundle.loadString(AppJsons.clusterLayer);
//   print('clusterLayer: $clusterLayer');
//   return clusterLayer;
// }
//
// Future<String> _getClusterCount() async {
//   final count = await rootBundle.loadString(AppJsons.clusterCountLayer);
//   print('count: $count');
//   return count;
// }
//
// Future<String> _getUnClusteredLayer() async {
//   final unClusteredPointLayer = await rootBundle.loadString(AppJsons.unClusteredPointLayer);
//   print('unClusteredPointLayer: $unClusteredPointLayer');
//   return jsonEncode(unClusteredPointLayer);
// }
