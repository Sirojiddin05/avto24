import 'dart:convert';
import 'dart:math';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:geolocator/geolocator.dart' as locator;
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/enums/car_on_map.dart';
import 'package:i_watt_app/core/util/enums/location_permission_status.dart';
import 'package:i_watt_app/core/util/enums/map_styles_enum.dart';
import 'package:i_watt_app/core/util/extensions/map_camera_options_extension.dart';
import 'package:i_watt_app/core/util/extensions/map_camera_state_extension.dart';
import 'package:i_watt_app/core/util/extensions/map_point_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/map/domain/usecases/get_map_box_api_key_usecase.dart';
import 'package:i_watt_app/features/profile/domain/usecases/determine_currency_usecase.dart';
import 'package:i_watt_app/features/profile/presentation/widgets/car_on_map_sheet.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:rxdart/rxdart.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final GetMapBoxApiKeyUseCase getMapBoxApiKeyUseCase;
  final DetermineCurrencyUseCase determineCurrencyUseCase;
  late final MapboxMap mapController;
  late final BuildContext context;
  List<ChargeLocationEntity> locations = [];
  Map<int, ChargeLocationEntity> locationMap = {};

  MapBloc(this.getMapBoxApiKeyUseCase, this.determineCurrencyUseCase) : super(const MapState()) {
    on<GetMapBoxApiKeyEvent>(_getMapBoxApiKey);
    add(const GetMapBoxApiKeyEvent());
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
    on<SetMapStyleEvent>(_setMapStyle);
    on<MoveMapCamera>(_moveMapCamera);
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

  void _initializeController(InitializeMapControllerEvent event, Emitter<MapState> emit) async {
    mapController = event.mapController;
    final currentStyle = StorageRepository.getString(StorageKeys.currentMapStyle, defValue: MapStylesEnum.streets.name);
    mapController.loadStyleURI(MapStylesEnum.values.firstWhere((element) => element.name == currentStyle).styleUrl);
    _removeMapBoxUiElements();
    final lastLat = StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final lastLong = StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    if (lastLat != -1 && lastLong != -1) add(MoveMapCamera(lastLat, lastLong, 14));
    context = event.context;
    emit(state.copyWith(isMapInitialized: true));
    mapController.setOnMapTapListener(_mapTapListener);
  }

  void _setMyPosition(SetMyPositionEvent event, Emitter<MapState> emit) async {
    emit(state.copyWith(userLocationAccessingStatus: FormzSubmissionStatus.inProgress));
    final locationStatus = await MyFunctions.getWhetherPermissionGranted();
    if (!locationStatus.isPermissionGranted) {
      add(SetLocationAccessStateEvent(status: locationStatus));
    }
    final value = await MyFunctions.getCurrentLocation();
    _determineCurrency(value?.latitude, value?.longitude);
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
    add(MoveMapCamera(value.latitude, value.longitude, 16));
    add(const ChangeLuminosityStateEvent(hasLuminosity: false));
  }

  void _setCarOnMap(SetCarOnMapEvent event, Emitter<MapState> emit) async {
    if (!state.locationAccessStatus.isPermissionGranted) return;
    _setUserLocationObject(state.userCurrentLat, state.userCurrentLong);
  }

  void _setLocationAccessState(SetLocationAccessStateEvent event, Emitter<MapState> emit) {
    emit(state.copyWith(
      userLocationAccessingStatus: FormzSubmissionStatus.failure,
      locationAccessStatus: event.status,
    ));
  }

  void _setLocationSingleOpened(SetLocationSingleOpened event, Emitter<MapState> emit) {
    emit(state.copyWith(locationSingleOpened: event.isOpened));
  }

  void _setPresentPlaceMarks(SetPresentPlaceMarks event, Emitter<MapState> emit) async {
    locations = event.locations;
    setLocations();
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

  void _setMapStyle(SetMapStyleEvent event, Emitter<MapState> emit) async {
    final style = event.mapStyle;
    final styleUri = style.styleUrl;
    await mapController.loadStyleURI(styleUri);
    setLocations();
  }

  void setLocations() async {
    final clusterLayerExists = await mapController.style.styleLayerExists("clusters");
    final clusterCountLayerExists = await mapController.style.styleLayerExists("cluster-count");
    final unClusteredLayerExists = await mapController.style.styleLayerExists("unclustered-point");
    final sourceExists = await mapController.style.styleSourceExists("earthquakes");
    if (clusterLayerExists || clusterCountLayerExists || unClusteredLayerExists && sourceExists) {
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

  void _removeMapBoxUiElements() async {
    await mapController.compass.updateSettings(CompassSettings(enabled: false));
    await mapController.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
    await mapController.logo.updateSettings(LogoSettings(enabled: false));
  }

  void _moveMapCamera(MoveMapCamera event, Emitter<MapState> emit) async {
    print('_moveMapCamera');
    final lat = event.lat;
    final long = event.long;
    final zoom = event.zoom;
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
      ['unclustered-point', 'clusters', 'user-location-layer'],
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
      _handleUserLocationTap();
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
    add(MoveMapCamera(point.lat.toDouble(), point.lng.toDouble(), neededZoom));
  }

  void _handlePointTap(int id, double lat, double lng) async {
    add(MoveMapCamera(lat, lng, 18));
    add(const SetLocationSingleOpened(isOpened: true));
    await showLocationSingle(context, locationMap[id]!);
    add(const SetLocationSingleOpened(isOpened: false));
  }

  void _handleUserLocationTap() async {
    final isSamePosition = await _isSamePosition(Position(state.userCurrentLong, state.userCurrentLat));
    if (isSamePosition) {
      showCarOnMapSheet(context);
    } else {
      add(MoveMapCamera(state.userCurrentLat, state.userCurrentLong, 16));
    }
  }

  Future<bool> _isSamePosition(Position position) async {
    final cameraState = await mapController.getCameraState();
    final center = cameraState.center.coordinates;
    final zoomLevel = cameraState.zoom;
    final isSameLat = center.lat.toStringAsFixed(6) == position.lat.toStringAsFixed(6);
    final isSameLong = center.lng.toStringAsFixed(6) == position.lng.toStringAsFixed(6);
    final isSameZoom = zoomLevel == 16;
    return isSameLat && isSameLong && isSameZoom;
  }

  int _determineZoomLevel(double distance, {double maxZoom = 14}) {
    const double scale = 1200;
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
    final clusterImage = await rootBundle.load(AppImages.clusterMark);
    final imageData = clusterImage.buffer.asUint8List();
    _addSingleImageToMap('cluster-icon', MbxImage(width: 20, height: 20, data: imageData));
    for (var location in locations) {
      final id = 'unclustered-point-${location.id}';
      final imageData = base64Decode(location.locationAppearance);
      _addSingleImageToMap(id, MbxImage(width: 63, height: 78, data: imageData));
      locationMap.putIfAbsent(location.id, () => location);
    }
  }

  void _addSingleImageToMap(String id, MbxImage image) async {
    await mapController.style.addStyleImage(id, 1, image, false, [], [], null);
  }

  Future<String> _getClusterSource() async {
    final clusterSource = {
      "type": "geojson",
      "cluster": true,
      "clusterMaxZoom": 23,
      "clusterRadius": 20,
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
          "anchor": location.vendor.integrated ? "bottom" : "center",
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
        "icon-size": [
          "step",
          ["get", "point_count"],
          0.22, // Default size for small clusters
          9,
          0.3, // Default size for small clusters
          99, // If point_count is greater than 10
          0.4, // Icon size for medium clusters
          1000, // If point_count is greater than 50
          0.4 // Icon size for large clusters
        ],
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
        "text-font": ["Inter Bold", "Arial Unicode MS Bold"],
        "text-size": 14,
        "text-anchor": "center",
        "text-allow-overlap": true,
        "text-ignore-placement": true
      },
      "minzoom": 0,
      "maxzoom": 22,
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
        "icon-allow-overlap": true,
        "icon-ignore-placement": true,
      },
      "paint": {
        "icon-opacity": 1.0,
        "icon-anchor": ["get", "anchor"],
      },
      "minzoom": 0,
      "maxzoom": 22,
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
        "icon-size": 0.3,
        "icon-anchor": "center",
        "icon-allow-overlap": true,
        "icon-ignore-placement": true, // Ignore placement to always display the user icon
      },
      "minzoom": 8,
      "maxzoom": 22,
    };
    return jsonEncode(userLocation);
  }

  // 38.7965121,70.9846848
  void _determineCurrency(double? currentLat, double? currentLong) async {
    if (StorageRepository.getString(StorageKeys.currentCurrency).isNotEmpty) {
      return;
    }
    if (currentLat == null || currentLong == null) {
      await StorageRepository.putString(StorageKeys.currentCurrency, 'UZS');
      return;
    }
    final result = await determineCurrencyUseCase(Position(currentLong, currentLat));
    if (result.isRight) {
      await StorageRepository.putString(StorageKeys.currentCurrency, result.right.code);
    }
  }

  EventTransformer<MyEvent> debounce<MyEvent>(Duration duration) {
    return (events, mapper) {
      return events.debounceTime(duration).flatMap(mapper);
    };
  }
}
