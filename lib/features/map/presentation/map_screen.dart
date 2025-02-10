import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/car_on_map_bloc/car_on_map_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_tapped_bloc/location_tapped_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/user_location_bloc/location_service_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/fuel_location_single_sheet.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/get_charge_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/map_controllers.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/map_header_widgets.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/map_locations_loading_indicator.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/map_quick_filters.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/opacity_container.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with WidgetsBindingObserver, TickerProviderStateMixin {
  late final AnimationController headerSizeController;
  late final LocationsBloc locationsBloc;
  late final MapBloc mapBloc;
  late final MapLibreMapController mapController;
  late final UserLocationBloc userLocationBloc;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    mapBloc = context.read<MapBloc>();
    userLocationBloc = UserLocationBloc();
    locationsBloc = LocationsBloc(
      getChargeLocationsUseCase: GetChargeLocationsUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
      saveStreamUseCase: SaveUnSaveStreamUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
    );
    headerSizeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocationsBloc>.value(value: locationsBloc),
        BlocProvider<UserLocationBloc>.value(value: userLocationBloc),
        BlocProvider.value(value: context.read<LanguageBloc>()),
      ],
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            MultiBlocListener(
              listeners: [
                BlocListener<FilterBloc, FilterState>(
                  listenWhen: (o, n) {
                    final isConnectorTypesChanged = o.connectorTypes != n.connectorTypes;
                    final isPowerTypesChanged = o.powerTypes != n.powerTypes;
                    final isStatusesChanged = o.statuses != n.statuses;
                    final isPetrolTypesChanged = o.petrolTypes != n.petrolTypes;
                    final isOtherFuelTypesChanged = o.otherFuelTypes != n.otherFuelTypes;
                    return isConnectorTypesChanged ||
                        isPowerTypesChanged ||
                        isStatusesChanged ||
                        isPetrolTypesChanged ||
                        isOtherFuelTypesChanged;
                  },
                  listener: (ctx, state) {
                    mapBloc.add(
                      LocationsFiltered(
                        connectorTypes: state.connectorTypes,
                        powerTypes: state.powerTypes,
                        locationStatuses: state.statuses,
                        otherFuelTypes: state.otherFuelTypes,
                        petrolTypes: state.petrolTypes,
                      ),
                    );
                  },
                ),
                BlocListener<UserLocationBloc, UserLocationState>(
                  listener: (ctx, state) {
                    mapBloc.add(
                      SetUserLocationEvent(
                        lat: state.userCurrentLat,
                        long: state.userCurrentLong,
                      ),
                    );
                  },
                ),
                BlocListener<CarOnMapBloc, CarOnMapState>(
                  listenWhen: (o, n) => o.carOnMap != n.carOnMap,
                  listener: (context, state) {
                    mapBloc.add(SetCarOnMapEvent(carOnMap: state.carOnMap));
                  },
                ),
                BlocListener<MapBloc, MapState>(
                  listenWhen: (o, n) => o.locationSingleOpened != n.locationSingleOpened,
                  listener: (context, state) {
                    if (state.locationSingleOpened) {
                      headerSizeController.reverse();
                    } else {
                      headerSizeController.forward();
                    }
                  },
                ),
                BlocListener<MapBloc, MapState>(
                  listenWhen: (o, n) => o.isMapInitialized != n.isMapInitialized,
                  listener: (context, state) {
                    if (state.isMapInitialized) {
                      headerSizeController.forward();
                    }
                  },
                ),
                BlocListener<LocationTappedBloc, LocationTappedState>(
                  listener: (context, state) async {
                    Future.delayed(const Duration(milliseconds: 100), () async {
                      final location = state.location;
                      final lat = double.tryParse(location.latitude) ?? 0;
                      final long = double.tryParse(location.longitude) ?? 0;
                      mapBloc.add(MapCameraMovedEvent(lat - 0.00045, long, 18));
                      mapBloc.add(const SetLocationSingleOpened(isOpened: true));
                      if (location.type == LocationType.FUEL.name) {
                        await showFuelLocationSingle(
                          context,
                          state.location.id,
                          title: state.location.name,
                          address: location.address,
                        );
                      } else {
                        await showChargeLocationSingle(
                          context,
                          id: location.id,
                          title: '${location.vendor.name} "${location.locationName}"',
                          address: location.address,
                          longitude: double.tryParse(location.longitude) ?? 0,
                          latitude: double.tryParse(location.latitude) ?? 0,
                        );
                      }
                      // await showFuelLocationSingle(context, state.location);
                      mapBloc.add(const SetLocationSingleOpened(isOpened: false));
                    });
                  },
                ),
              ],
              child: MapLibreMap(
                styleString: 'https://maps-dev.commeta.io/styles/streets/style.json',
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    StorageRepository.getDouble(StorageKeys.latitude, defValue: 41.311081),
                    StorageRepository.getDouble(StorageKeys.longitude, defValue: 69.240562),
                  ),
                  zoom: 18,
                ),
                onMapCreated: _onMapCreated,
                onStyleLoadedCallback: () {
                  mapBloc.add(const StyleLoadedEvent());
                },
                compassEnabled: false,
              ),
            ),
            MapHeaderWidgets(sizeController: headerSizeController),
            MapControllers(sizeController: headerSizeController),
            MapQuickFilters(headerSizeController: headerSizeController),
            const MapLocationsLoadingIndicator(),
          ],
        ),
      ),
    );
  }

  void _onMapCreated(MapLibreMapController controller) async {
    mapController = controller;
    mapBloc.add(InitializeMapControllerEvent(mapController: controller, context: context));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      userLocationBloc.add(CheckIfSettingsTriggered());
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
