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
    mapController.compass.updateSettings(CompassSettings(enabled: false));
    mapController.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
    mapController.logo.updateSettings(LogoSettings(enabled: false));
    final lastLat = StorageRepository.getDouble(StorageKeys.latitude, defValue: -1);
    final lastLong = StorageRepository.getDouble(StorageKeys.longitude, defValue: -1);
    if (lastLat != -1 && lastLong != -1) _moveMapCamera(lastLat, lastLong, 16);
    context = event.context;
    emit(state.copyWith(isMapInitialized: true));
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
              final isSame = await isSamePosition(LatLng(value.latitude, value.longitude));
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
          final isSame = await isSamePosition(position);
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
    try {
      locations = event.locations;
      addImagesToMap();
      mapController.style.styleSourceExists("earthquakes").then((value) async {
        if (!value) {
          final source = getClusterSource();
          mapController.style.addStyleSource("earthquakes", source);
        }
      });
      mapController.style.styleLayerExists("clusters").then((value) async {
        if (!value) {
          final layer = getClusterLayer();
          mapController.style.addStyleLayer(layer, null);
          final clusterCountLayer = getClusterCount();
          mapController.style.addStyleLayer(clusterCountLayer, null);
          final unClusteredLayer = getUnClusteredLayer();
          mapController.style.addStyleLayer(unClusteredLayer, null);
        }
      });
    } catch (e) {
      print('error: $e');
    }
  }

  String getClusterSource() {
    final clusterSource = {
      "type": "geojson",
      "cluster": true,
      "clusterMaxZoom": 14,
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
          "id": "ak16994521",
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

  String getClusterLayer() {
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

  String getClusterCount() {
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

  String getUnClusteredLayer() {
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
      }
    };
    return jsonEncode(unClusteredLayer);
  }

  void addImagesToMap() async {
    print('addImagesToMap: ${locations.length}');
    for (var location in locations) {
      final id = location.id.toString(); // Unique id for each image
      print('id: $id');
      final imageData = base64Decode(location.locationAppearance); // Image data
      await mapController.style.addStyleImage(
        'unclustered-point-$id',
        1,
        MbxImage(width: 63, height: 78, data: imageData),
        false,
        [],
        [],
        null,
      );
    }
    try {
      final clusterImage = await rootBundle.load(AppImages.clusterMark);
      final imageData = clusterImage.buffer.asUint8List();
      await mapController.style.addStyleImage(
        'cluster-icon',
        1,
        MbxImage(width: 20, height: 20, data: imageData),
        false,
        [],
        [],
        null,
      );
    } catch (e) {
      print('clusterImage: $e');
    }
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

  void _moveMapCamera(double lat, double long, double zoom) async {
    final cameraState = await mapController.getCameraState();
    final options = cameraState.cameraOptionsFromState();
    final newOptions = options.copyWith(
      center: options.center?.copyWith(latitude: lat, longitude: long),
      zoom: zoom,
    );
    mapController.easeTo(
      newOptions,
      MapAnimationOptions(duration: AppConstants.animationDuration.inMilliseconds),
    );
  }

  double getDynamicClusterThreshold(double zoomLevel) {
    const double baseThreshold = 10.0;
    double dynamicThreshold = baseThreshold / pow(2, zoomLevel);
    return dynamicThreshold;
  }

  double getDistance(double lat1, double lon1, double lat2, double lon2) {
    const double R = 6371;
    final double dLat = _degToRad(lat2 - lat1);
    final double dLon = _degToRad(lon2 - lon1);
    final double a =
        sin(dLat / 2) * sin(dLat / 2) + cos(_degToRad(lat1)) * cos(_degToRad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _degToRad(double deg) {
    return deg * (pi / 180);
  }

  Future<Uint8List> _getClusterAppearance({required int placeCount, required bool withLuminosity}) async {
    return await MyFunctions.getBytesFromCanvas(
      width: 150,
      height: 150,
      placeCount: placeCount,
      context: context,
      image: withLuminosity ? AppImages.clusterMarkWithLuminosity : AppImages.clusterMark,
      shouldAddText: true,
      shouldAddShadow: false,
    );
  }

  Future<bool> isSamePosition(LatLng position) async {
    final cameraState = await mapController.getCameraState();
    final center = cameraState.center.coordinates;
    final zoomLevel = cameraState.zoom;
    final isSameLat = center.lat.toStringAsFixed(6) == position.latitude.toStringAsFixed(6);
    final isSameLong = center.lng.toStringAsFixed(6) == position.longitude.toStringAsFixed(6);
    final isSameZoom = zoomLevel == 16;
    return isSameLat && isSameLong && isSameZoom;
  }

  EventTransformer<MyEvent> debounce<MyEvent>(Duration duration) =>
      (events, mapper) => events.debounceTime(duration).flatMap(mapper);
}
