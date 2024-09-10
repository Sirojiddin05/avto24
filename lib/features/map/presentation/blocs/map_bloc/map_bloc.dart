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
    locations = event.locations;
    mapController.annotations.createPointAnnotationManager().then((value) async {
      pointAnnotationManager = value;
      add(const ClusterMarkersEvent());
    });
  }

  void _clusterMarkers(ClusterMarkersEvent event, Emitter<MapState> emit) async {
    final cameraState = await mapController.getCameraState();
    final zoomLevel = cameraState.zoom;
    double clusterThreshold = getDynamicClusterThreshold(zoomLevel); // Distance threshold for clustering in km
    List<Map<String, dynamic>> clusters = [];

    for (int i = 0; i < locations.length; i++) {
      final location = locations[i];
      final double lat = double.tryParse(location.latitude) ?? 0;
      final double lon = double.tryParse(location.longitude) ?? 0;
      final Uint8List image = base64Decode(location.locationAppearance);

      bool addedToCluster = false;

      for (var cluster in clusters) {
        final clusterLat = cluster['latitude'];
        final clusterLon = cluster['longitude'];
        final distance = getDistance(lat, lon, clusterLat, clusterLon);

        if (distance < clusterThreshold) {
          cluster['points'].add({'latitude': lat, 'longitude': lon, 'image': image});
          addedToCluster = true;
          break;
        }
      }

      if (!addedToCluster) {
        clusters.add({
          'latitude': lat,
          'longitude': lon,
          'points': [
            {
              'latitude': lat,
              'longitude': lon,
              'image': image,
            }
          ],
        });
      }
    }

    await pointAnnotationManager?.deleteAll();

    for (var cluster in clusters) {
      final points = cluster['points'] as List<Map>;
      if (points.length > 1) {
        final Uint8List clusterImage = await _getClusterAppearance(placeCount: points.length, withLuminosity: false);
        final PointAnnotationOptions clusterMarker = PointAnnotationOptions(
          geometry: Point(
            coordinates: Position(
              cluster['longitude'],
              cluster['latitude'],
            ),
          ),
          image: clusterImage, // Increase size for clusters
          iconAnchor: IconAnchor.CENTER,
        );
        pointAnnotationManager?.create(clusterMarker);
        return;
      } else {
        for (var point in cluster['points']) {
          final PointAnnotationOptions pointMarker = PointAnnotationOptions(
            geometry: Point(
              coordinates: Position(
                point['longitude'],
                point['latitude'],
              ),
            ),
            image: point['image'],
            iconAnchor: IconAnchor.BOTTOM,
          );
          pointAnnotationManager?.create(pointMarker);
        }
      }
    }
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
