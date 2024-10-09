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
import 'package:i_watt_app/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:i_watt_app/features/list/domain/usecases/get_charge_locations_usecase.dart';
import 'package:i_watt_app/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:i_watt_app/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';
import 'package:i_watt_app/features/map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:i_watt_app/features/map/presentation/blocs/map_locations_bloc/map_locations_bloc.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_controllers.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_header_widgets.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_locations_loading_indicator.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_quick_filters.dart';
import 'package:i_watt_app/features/map/presentation/widgets/opacity_container.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/currency_bloc/currency_bloc.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/map_style_bloc/map_style_bloc.dart';
import 'package:i_watt_app/service_locator.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with WidgetsBindingObserver, TickerProviderStateMixin {
  late final AnimationController headerSizeController;
  late final ChargeLocationsBloc chargeLocationsBloc;
  late final MapBloc mapBloc;
  late final UserLocationBloc userLocationBloc;
  late final CurrencyBloc currencyBloc;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    mapBloc = BlocProvider.of<MapBloc>(context);
    currencyBloc = BlocProvider.of<CurrencyBloc>(context);
    userLocationBloc = UserLocationBloc();
    chargeLocationsBloc = ChargeLocationsBloc(
      getChargeLocationsUseCase: GetChargeLocationsUseCase(serviceLocator<ChargeLocationsRepositoryImpl>()),
      saveStreamUseCase: SaveUnSaveStreamUseCase(serviceLocator<ChargeLocationsRepositoryImpl>()),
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
        BlocProvider<ChargeLocationsBloc>.value(
          value: chargeLocationsBloc,
        ),
        BlocProvider<UserLocationBloc>.value(
          value: userLocationBloc,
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
                    mapBloc.add(
                      SetUserLocationEvent(
                        lat: state.userCurrentLat,
                        long: state.userCurrentLong,
                      ),
                    );
                    final isAuthenticated =
                        context.read<AuthenticationBloc>().state.authenticationStatus.isAuthenticated;
                    if (!StorageRepository.getBool(StorageKeys.isCurrencySet, defValue: false) && isAuthenticated) {
                      currencyBloc.add(DetermineCurrencyEvent(state.userCurrentLat, state.userCurrentLong));
                    }
                  },
                ),
                BlocListener<MapLocationsBloc, MapLocationsState>(
                  listenWhen: (o, n) => o.chargeLocations != n.chargeLocations,
                  listener: (ctx, state) {
                    mapBloc.add(SetPresentPlaceMarks(state.chargeLocations));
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
                BlocListener<MapStyleBloc, MapStyleState>(
                  listenWhen: (o, n) => o.mapStyle != n.mapStyle,
                  listener: (context, state) {
                    mapBloc.add(MapStyleSetEvent(mapStyle: state.mapStyle));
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
                      await showLocationSingle(context, state.location);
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
                onStyleLoadedCallback: () {
                  print('onStyleLoadedCallback');
                  mapController.onSymbolTapped.add((id) {
                    print('Symbol tapped: $id');
                  });
                  mapController.onSymbolTapped.add((id) {
                    print('Symbol tapped: $id');
                  });
                },
              ),
              // MapWidget(
              //   key: const ValueKey("mapWidget"),
              //   onMapCreated: _onMapCreated,
              //
              //   styleUri: MapStylesEnum.values
              //       .firstWhere(
              //           (element) => element.name == StorageRepository.getString(StorageKeys.currentMapStyle, defValue: MapStylesEnum.streets.name))
              //       .styleUrl,
              //   onLongTapListener: (MapContentGestureContext c) async {
              //     await showModalBottomSheet(
              //       context: context,
              //       isScrollControlled: true,
              //       useRootNavigator: true,
              //       backgroundColor: Colors.transparent,
              //       builder: (ctx) {
              //         return const MapStylesBottomSheet();
              //       },
              //     );
              //   },
              // ),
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

  late MapLibreMapController mapController;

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
