import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/location_single_sheet.dart';
import 'package:i_watt_app/features/common/data/repositories_impl/vendors_repository_impl.dart';
import 'package:i_watt_app/features/common/domain/usecases/get_vendor_single_usecase.dart';
import 'package:i_watt_app/features/common/presentation/blocs/car_on_map_bloc/car_on_map_bloc.dart';
import 'package:i_watt_app/features/common/presentation/blocs/location_tapped_bloc/location_tapped_bloc.dart';
import 'package:i_watt_app/features/common/presentation/blocs/user_location_bloc/location_service_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/fuel_location_single_sheet.dart';
import 'package:i_watt_app/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/list/domain/usecases/get_charge_locations_usecase.dart';
import 'package:i_watt_app/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:i_watt_app/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';
import 'package:i_watt_app/features/map/domain/entities/location_entity.dart';
import 'package:i_watt_app/features/map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:i_watt_app/features/map/presentation/blocs/map_locations_bloc/map_locations_bloc.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_controllers.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_header_widgets.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_locations_loading_indicator.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_quick_filters.dart';
import 'package:i_watt_app/features/map/presentation/widgets/opacity_container.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/currency_bloc/currency_bloc.dart';
import 'package:i_watt_app/service_locator.dart';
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
  late final MapLocationsBloc mapLocationsBloc;
  late final MapLibreMapController mapController;
  late final UserLocationBloc userLocationBloc;
  late final CurrencyBloc currencyBloc;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    mapLocationsBloc = BlocProvider.of<MapLocationsBloc>(context)..add(GetLocationsFromLocal());
    mapBloc = MapBloc();
    currencyBloc = BlocProvider.of<CurrencyBloc>(context);
    userLocationBloc = UserLocationBloc();
    locationsBloc = LocationsBloc(
      getChargeLocationsUseCase: GetChargeLocationsUseCase(serviceLocator<LocationsRepositoryImpl>()),
      saveStreamUseCase: SaveUnSaveStreamUseCase(serviceLocator<LocationsRepositoryImpl>()),
      getVendorSingleUseCase: GetVendorSingleUseCase(serviceLocator<VendorsRepositoryImpl>()),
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
        BlocProvider<LocationsBloc>.value(
          value: locationsBloc,
        ),
        BlocProvider<UserLocationBloc>.value(
          value: userLocationBloc,
        ),
        BlocProvider<MapBloc>.value(
          value: mapBloc,
        ),
      ],
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            MultiBlocListener(
              listeners: [
                BlocListener<UserLocationBloc, UserLocationState>(
                  listener: (ctx, state) {
                    print('user location state changed ${state.userCurrentLat} ${state.userCurrentLong}');
                    mapBloc.add(
                      SetUserLocationEvent(
                        lat: state.userCurrentLat,
                        long: state.userCurrentLong,
                      ),
                    );
                    final isAuthenticated = context.read<AuthenticationBloc>().state.authenticationStatus.isAuthenticated;
                    if (!StorageRepository.getBool(StorageKeys.isCurrencySet, defValue: false) && isAuthenticated) {
                      currencyBloc.add(DetermineCurrencyEvent(state.userCurrentLat, state.userCurrentLong));
                    }
                  },
                ),
                BlocListener<MapLocationsBloc, MapLocationsState>(
                  listenWhen: (o, n) {
                    final chargeLocationsChanged = o.chargeLocations != n.chargeLocations;
                    final fuelLocationsChanged = o.fuelLocations != n.fuelLocations;
                    return chargeLocationsChanged || fuelLocationsChanged;
                  },
                  listener: (ctx, state) {
                    mapBloc.add(
                      SetPresentPlaceMarks(
                        state.chargeLocations,
                        state.fuelLocations,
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
                BlocListener<LocationTappedBloc, LocationTappedState>(
                  listener: (context, state) async {
                    Future.delayed(const Duration(milliseconds: 100), () async {
                      final location = state.location;
                      final lat = double.tryParse(location.latitude) ?? 0;
                      final long = double.tryParse(location.longitude) ?? 0;
                      mapBloc.add(MapCameraMovedEvent(lat, long, 18));
                      mapBloc.add(const SetLocationSingleOpened(isOpened: true));
                      if (location.type == LocationType.FUEL.name) {
                        await showFuelLocationSingle(context, state.location.id);
                      } else {
                        await showLocationSingle(
                          context,
                          ChargeLocationEntity(
                            id: state.location.id,
                            locationName: state.location.locationName,
                            longitude: state.location.longitude,
                            latitude: state.location.latitude,
                            vendor: state.location.vendor,
                            address: state.location.address,
                            chargersCount: state.location.chargersCount,
                            connectorsCount: state.location.connectorsCount,
                            connectorsStatus: state.location.connectorsStatus,
                            distance: state.location.distance,
                            isFavorite: state.location.isFavorite,
                            logo: state.location.logo,
                            maxElectricPowers: state.location.maxElectricPowers,
                            commonStationId: state.location.commonStationId,
                          ),
                        );
                      }
                      // await showFuelLocationSingle(context, state.location);
                      mapBloc.add(const SetLocationSingleOpened(isOpened: false));
                    });
                  },
                ),
              ],
              child: MapLibreMap(
                styleString: 'https://maps-dev.commeta.io/styles/osm-liberty/style.json',
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    StorageRepository.getDouble(StorageKeys.latitude, defValue: 0),
                    StorageRepository.getDouble(StorageKeys.longitude, defValue: 0),
                  ),
                  zoom: 18,
                ),
                onMapCreated: _onMapCreated,
                compassEnabled: false,
              ),
            ),
            const MapOpacityContainer(),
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
    await Future.delayed(const Duration(seconds: 1));
    headerSizeController.forward();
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
