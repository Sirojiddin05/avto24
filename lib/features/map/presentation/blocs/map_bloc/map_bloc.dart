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
    on<ClusterMarkersEvent>(_clusterMarkers, transformer: debounce(const Duration(milliseconds: 500)));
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
    if (locationStatus.isPermissionGranted) {
      final value = await MyFunctions.getCurrentLocation();
      if (value != null) {
        if (value.latitude != state.userCurrentLat || value.longitude != state.userCurrentLong || event.forceSet) {
          await StorageRepository.putDouble(StorageKeys.latitude, value.latitude);
          await StorageRepository.putDouble(StorageKeys.longitude, value.longitude);
          final newMarker = await MyFunctions.getMyIcon(
            context: context,
            value: LatLng(value.latitude, value.longitude),
            onObjectTap: () async {
              final isSame = await _isSamePosition(LatLng(value.latitude, value.longitude));
              if (isSame) {
                showCarOnMapSheet(context);
              } else {
                _moveMapCamera(value.latitude, value.longitude, 16);
              }
            },
            userIcon: CarOnMap.defineType(StorageRepository.getString(StorageKeys.carOnMap)).imageOnMap,
          );
          emit(state.copyWith(
            userLocationObject: newMarker,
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
    } else {
      add(SetLocationAccessStateEvent(status: locationStatus));
    }
  }

  void _setCarOnMap(SetCarOnMapEvent event, Emitter<MapState> emit) async {
    if (state.locationAccessStatus.isPermissionGranted) {
      final position = LatLng(state.userCurrentLat, state.userCurrentLong);
      final newMarker = await MyFunctions.getMyIcon(
        context: context,
        value: position,
        onObjectTap: () async {
          final isSame = await _isSamePosition(position);
          if (isSame) {
            showCarOnMapSheet(context);
          } else {
            _moveMapCamera(position.latitude, position.longitude, 16);
          }
        },
        userIcon: CarOnMap.defineType(StorageRepository.getString(StorageKeys.carOnMap)).imageOnMap,
      );
      emit(state.copyWith(userLocationObject: newMarker));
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
    _addImagesToMap();
    mapController.style.styleSourceExists("earthquakes").then((value) async {
      if (!value) {
        final source = await _getClusterSource();
        mapController.style.addStyleSource("earthquakes", source);
      }
    });
    mapController.style.styleLayerExists("clusters").then((value) async {
      if (!value) {
        try {
          final layer = await _getClusterLayer();
          mapController.style.addStyleLayer(layer, null);
          final clusterCountLayer = await _getClusterCount();
          mapController.style.addStyleLayer(clusterCountLayer, null);
          final unClusteredLayer = await _getUnClusteredLayer();
          mapController.style.addStyleLayer(unClusteredLayer, null);
        } catch (e) {
          print('clusterLayer error: $e');
        }
      }
    });
  }

  void _clusterMarkers(ClusterMarkersEvent event, Emitter<MapState> emit) async {
    var options = <PointAnnotationOptions>[];
    for (int i = 0; i < locations.length; i++) {
      final location = locations[i];
      final Uint8List list = base64Decode(location.locationAppearance);
      final lat = double.tryParse(location.latitude) ?? 0;
      final long = double.tryParse(location.longitude) ?? 0;
      final point = PointAnnotationOptions(
        geometry: Point(
          coordinates: Position(
            long,
            lat,
          ),
        ),
        image: list,
        iconAnchor: IconAnchor.BOTTOM,
      );
      options.add(point);
    }
    pointAnnotationManager?.createMulti(options);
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
    print('zoom ${cameraState.zoom + 1}');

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
    final isCluster = feature.layers.contains('clusters') ?? false;
    if (isCluster) {
      _handleClusterTap(feature.queriedFeature.source, feature.queriedFeature.feature);
      return;
    }
    final isUnClusteredPoint = feature.layers.contains('unclustered-point') ?? false;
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
        "icon-opacity": 1.0 // Ensure icons are fully visible
      },
    };
    return jsonEncode(unClusteredLayer);
  }

  Future<bool> _isSamePosition(LatLng position) async {
    final cameraState = await mapController.getCameraState();
    final center = cameraState.center.coordinates;
    final zoomLevel = cameraState.zoom;
    final isSameLat = center.lat.toStringAsFixed(6) == position.latitude.toStringAsFixed(6);
    final isSameLong = center.lng.toStringAsFixed(6) == position.longitude.toStringAsFixed(6);
    final isSameZoom = zoomLevel == 16;
    return isSameLat && isSameLong && isSameZoom;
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
