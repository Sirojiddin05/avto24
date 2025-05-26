import 'dart:async';

import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/config/app_theme/dark.dart';
import 'package:avto_24_navigator_package/core/config/app_theme/light.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/asset_bundle.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/charge_locations_db_helper.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/fuel_locations_db_helper.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/pin_images_db_helper.dart';
import 'package:avto_24_navigator_package/core/util/enums/instructions_type.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/authorization/data/repositories_impl/sign_in_repository_impl.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/core_login_use_case.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/repositories_impl/charging_process_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/usecases/get_charging_processes.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/usecases/start_charging_process_usecase.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/usecases/stop_charging_process_usecase.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/bloc/charging_process_bloc/charging_process_bloc.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/about_us_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/connector_types_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/facilities_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/location_filter_key_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/notifications_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/power_groups_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/search_history_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/socket_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/connect_to_socket_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/delete_all_search_histories.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/delete_single_search_history.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/disconnect_from_socket.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_about_us_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_connector_types_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_facilities_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_help_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_location_filter_keys_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_notification.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_notification_detail.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_power_groups_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_search_history.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_telegram_link_use_case.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/meter_value_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/parking_data_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/post_search_history_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/read_all_notifications.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/register_device_id_key_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/start_command_result_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/stop_command_result_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/transaction_cheque_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/car_on_map_bloc/car_on_map_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/connector_types_bloc/connector_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/facilities_bloc/facilities_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/internet_bloc/internet_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_statuses_bloc/location_statuses_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_tapped_bloc/location_tapped_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/notification_bloc/notification_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/power_types_bloc/power_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/search_history_bloc/search_history_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_fuel_station_data_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_transaction_id_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/map/data/repositories_impl/map_repository_impl.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_fuel_locations_from_local%20_source_usecase.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_fuel_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_locations_from_local_source_usecase.dart';
import 'package:avto_24_navigator_package/features/map/domain/usecases/get_map_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:avto_24_navigator_package/features/navigation/data/repositories_impl/instructions_repository_impl.dart';
import 'package:avto_24_navigator_package/features/navigation/domain/usecases/get_instructions_usecase.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/blocs/deeplink_bloc/deep_link_bloc.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/blocs/instructions_bloc/instructions_bloc.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/home_screen.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/change_language_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/payments_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/profile_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/change_language_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/confirm_credit_card_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/create_credit_card_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/delete_credit_card_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/get_cards_offers_and_terms_use_case.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/get_credit_cards_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/get_user_data_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/pay_with_card_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/credit_cards_bloc/credit_cards_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/payments_bloc/payments_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/splash/presentation/splash_sreen.dart';
import 'package:avto_24_navigator_package/generated/codegen_loader.g.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'firebase_options.dart';

Future<void> setUpNavigator() async {
  // runZonedGuarded(() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await setupLocator();
  await MyFunctions.currentVersionAsync;
  navigatorServiceLocator<ChargeLocationsDbHelper>().init();
  navigatorServiceLocator<FuelLocationsDbHelper>().init();
  navigatorServiceLocator<PinImagesDbHelper>().init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform, name: "navigator");
  // }, (error, stack) async {
  //   if (kDebugMode) {
  //     print("#App\n$error\n$stack");
  //   }
  //   await Sentry.captureException(error, stackTrace: stack);
  // });
}

disposeNavigator() {
  navigatorServiceLocator.reset();
}

class Avto24Navigator extends StatefulWidget {
  final String? token;
  final Future<String?> Function() loginCallback;
  final Future<bool> Function(String paymentId) doPayment;
  final VoidCallback popFunction;
  final VoidCallback openActionSheet;
  final Locale locale;
  final Map<String, String> language;

  const Avto24Navigator({
    super.key,
    required this.popFunction,
    required this.locale,
    required this.doPayment,
    this.token,
    required this.language,
    required this.loginCallback,
    required this.openActionSheet,
  });

  @override
  State<Avto24Navigator> createState() => _Avto24NavigatorState();
}

class _Avto24NavigatorState extends State<Avto24Navigator> {
  @override
  void initState() {
    super.initState();
    StorageRepository.putString(StorageKeys.currentLanguage, widget.locale.languageCode);
  }

  List<Locale> get _supportedLocales => [
        const Locale('en'),
        const Locale('uz'),
        const Locale('ro'),
        const Locale('ka'),
        const Locale('ru'),
      ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => DeepLinkBloc()),
        BlocProvider(create: (context) => CarOnMapBloc()),
        BlocProvider(create: (context) => LocationTappedBloc()),
        BlocProvider(create: (context) => ThemeSwitcherBloc()),
        BlocProvider(create: (context) => FilterBloc()),
        BlocProvider(
            create: (context) => LanguageBloc(
                  ChangeLanguageUseCase(navigatorServiceLocator<ChangeLanguageRepositoryImpl>()),
                  widget.language,
                )),
        BlocProvider(create: (context) => InternetBloc(Connectivity())),
        BlocProvider(
          create: (context) => FacilitiesBloc(
            GetFacilitiesUseCase(navigatorServiceLocator<FacilitiesRepositoryImpl>()),
          )..add(GetFacilitiesEvent()),
          lazy: false,
        ),
        BlocProvider(
          create: (context) => MapBloc(
            navigatorServiceLocator<PinImagesDbHelper>(),
            GetChargeLocationsFromLocalSourceUseCase(navigatorServiceLocator<MapRepositoryImpl>()),
            GetMapChargeLocationsUseCase(navigatorServiceLocator<MapRepositoryImpl>()),
            GetFuelLocationsUseCase(navigatorServiceLocator<MapRepositoryImpl>()),
            GetFuelLocationsFromLocalSourceUseCase(navigatorServiceLocator<MapRepositoryImpl>()),
          ),
          lazy: false,
        ),
        BlocProvider(
          create: (context) => InstructionsBloc(
            GetInstructionsUseCase(
              navigatorServiceLocator<IWattInstructionsRepositoryImpl>(),
            ),
          )..add(GetInstructionsEvent(InstructionsType.instruction.name)),
          lazy: false,
        ),
        BlocProvider(
          create: (context) => CreditCardsBloc(
            createCreditCardUseCase: CreateCreditCardUseCase(navigatorServiceLocator<PaymentRepositoryImpl>()),
            confirmCreditCardUseCase: ConfirmCreditCardUseCase(navigatorServiceLocator<PaymentRepositoryImpl>()),
            deleteCardUseCase: DeleteCreditCardUseCase(navigatorServiceLocator<PaymentRepositoryImpl>()),
            getCreditCardsUseCase: GetCreditCardsUseCase(navigatorServiceLocator<PaymentRepositoryImpl>()),
          ),
        ),
        BlocProvider(
          create: (context) => AuthenticationBloc(
            RegisterDeviceIdAndKeyUseCase(navigatorServiceLocator<NotificationsRepositoryImpl>()),
            CoreLoginUseCase(navigatorServiceLocator<SignInRepositoryImpl>()),
            widget.loginCallback,
          )..add(InAppUserAuthenticated(widget.token)),
        ),
        BlocProvider(
          create: (context) => FuelPaymentBloc(
            getFuelStationDataUseCase: GetFuelStationDataUseCase(navigatorServiceLocator()),
            getTransactionIdUseCase: GetTransactionIdUseCase(navigatorServiceLocator()),
            paymentCallback: widget.doPayment,
          ),
        ),
        BlocProvider(
          create: (context) => ChargingProcessBloc(
            startChargingProcessUseCase: StartChargingProcessUseCase(
              navigatorServiceLocator<ChargingProcessRepositoryImpl>(),
            ),
            stopChargingProcessUseCase: StopChargingProcessUseCase(
              navigatorServiceLocator<ChargingProcessRepositoryImpl>(),
            ),
            meterValueStreamUseCase: MeterValueStreamUseCase(
              navigatorServiceLocator<SocketRepositoryImpl>(),
            ),
            transactionChequeStreamUseCase: TransactionChequeStreamUseCase(
              navigatorServiceLocator<SocketRepositoryImpl>(),
            ),
            connectToSocketUseCase: ConnectToSocketUseCase(
              navigatorServiceLocator<SocketRepositoryImpl>(),
            ),
            disconnectFromSocketUseCase: DisconnectFromSocketUseCase(
              navigatorServiceLocator<SocketRepositoryImpl>(),
            ),
            getChargingProcessUseCase: GetChargingProcessUseCase(
              navigatorServiceLocator<ChargingProcessRepositoryImpl>(),
            ),
            startCommandResultStreamUseCase: StartCommandResultStreamUseCase(
              navigatorServiceLocator<SocketRepositoryImpl>(),
            ),
            stopCommandResultStreamUseCase: StopCommandResultStreamUseCase(
              navigatorServiceLocator<SocketRepositoryImpl>(),
            ),
            parkingDataStreamUseCase: ParkingDataStreamUseCase(
              navigatorServiceLocator<SocketRepositoryImpl>(),
            ),
          ),
        ),
        BlocProvider(
          create: (context) => ConnectorTypesBloc(
            GetConnectorTypesUseCase(
              navigatorServiceLocator<ConnectorTypesRepositoryImpl>(),
            ),
          )..add(GetConnectorTypesEvent()),
        ),
        BlocProvider(
          create: (context) => PowerTypesBloc(
            GetPowerTypesUseCase(
              navigatorServiceLocator<PowerTypesRepositoryImpl>(),
            ),
          )..add(GetPowerTypesEvent()),
        ),
        BlocProvider(
          create: (context) => LocationStatusesBloc(
            GetLocationFilterKeysUseCase(
              navigatorServiceLocator<LocationFilterKeyRepositoryImpl>(),
            ),
          )..add(GetLocationStatusesEvent()),
        ),
        BlocProvider(
          create: (context) => AboutUsBloc(
            GetHelpUseCase(navigatorServiceLocator<AboutUsRepositoryImpl>()),
            GetAboutUsUseCase(navigatorServiceLocator<AboutUsRepositoryImpl>()),
            GetTelegramLinkUseCase(navigatorServiceLocator<AboutUsRepositoryImpl>()),
          )
            ..add(GetHelpEvent())
            ..add(GetTelegramLinkEvent()),
          lazy: false,
        ),
        BlocProvider(
          create: (context) => NotificationBloc(
            readAllUseCase: ReadAllNotificationsUseCase(
              navigatorServiceLocator<NotificationsRepositoryImpl>(),
            ),
            getNotificationUseCase: GetNotificationsUseCase(
              navigatorServiceLocator<NotificationsRepositoryImpl>(),
            ),
            getNotificationDetailUseCase: GetNotificationDetailUseCase(
              navigatorServiceLocator<NotificationsRepositoryImpl>(),
            ),
          ),
        ),
        BlocProvider(
          create: (context) => SearchHistoryBloc(
            getSearchHistoryUseCase: GetSearchHistoryUseCase(
              navigatorServiceLocator<SearchHistoryRepositoryImpl>(),
            ),
            deleteAllSearchHistoryUseCase: DeleteAllSearchHistoryUseCase(
              navigatorServiceLocator<SearchHistoryRepositoryImpl>(),
            ),
            deleteSingleSearchHistoryUseCase: DeleteSingleSearchHistoryUseCase(
              navigatorServiceLocator<SearchHistoryRepositoryImpl>(),
            ),
            postSearchHistoryUseCase: PostSearchHistoryUseCase(
              navigatorServiceLocator<SearchHistoryRepositoryImpl>(),
            ),
          ),
        ),
        BlocProvider(
          create: (context) => ProfileBloc(
            GetUserDataUseCase(navigatorServiceLocator<ProfileRepositoryImpl>()),
            UpdateProfileDataUseCase(navigatorServiceLocator<ProfileRepositoryImpl>()),
            DeleteAccountUseCase(navigatorServiceLocator<ProfileRepositoryImpl>()),
          ),
        ),
        BlocProvider(
          create: (context) => PaymentBloc(
            PayWithCardUseCase(navigatorServiceLocator<PaymentRepositoryImpl>()),
            GetCardsOffersAndTermsUseCase(navigatorServiceLocator<PaymentRepositoryImpl>()),
          ),
        ),
      ],
      child: DefaultAssetBundle(
        bundle: Avto24NavigatorAssetBundle(),
        child: WillPopScope(
          onWillPop: () async {
            widget.popFunction();
            return true;
          },
          child: EasyLocalization(
            path: 'assets/translations',
            assetLoader: const CodegenLoader(),
            supportedLocales: _supportedLocales,
            fallbackLocale: _supportedLocales.contains(widget.locale) ? widget.locale : _supportedLocales.first,
            startLocale: _supportedLocales.contains(widget.locale) ? widget.locale : _supportedLocales.first,
            saveLocale: true,
            child: MyApp(
              popFunction: widget.popFunction,
              doPayment: widget.doPayment,
              openActionSheet: widget.openActionSheet,
            ),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatefulWidget {
  final VoidCallback popFunction;
  final VoidCallback openActionSheet;
  final Future<bool> Function(String paymentId) doPayment;

  const MyApp({super.key, required this.popFunction, required this.doPayment, required this.openActionSheet});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  NavigatorState get _navigator => _navigatorKey.currentState!;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    bool onBoarding = StorageRepository.getBool(StorageKeys.onBoarding, defValue: false);
    if (!onBoarding) {
      context.read<InstructionsBloc>().add(GetInstructionsEvent(InstructionsType.onboarding.name));
    }
  }

  @override
  void didChangeDependencies() {
    // MyFunctions.preCacheNecessaryIcons(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    precacheImage(const AssetImage(AppImages.splashBackground), context);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
      child: BlocBuilder<ThemeSwitcherBloc, ThemeSwitcherState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Avto24',
            debugShowCheckedModeBanner: false,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            navigatorKey: _navigatorKey,
            theme: themeState.appTheme.isLight ? LightTheme.theme() : DarkTheme.theme(),
            themeAnimationDuration: AppConstants.animationDuration,
            initialRoute: '/',
            onGenerateRoute: (routeSettings) => MaterialPageRoute(builder: (ctx) => const SplashScreen()),
            builder: (context, child) => BlocListener<AuthenticationBloc, AuthenticationState>(
              child: child,
              listenWhen: (o, n) => o.authenticationStatus != n.authenticationStatus && n.isRebuild,
              listener: (context, state) async {
                await Future.delayed(const Duration(milliseconds: 300));
                if (!state.authenticationStatus.isUnKnown) {
                  _navigator.pushAndRemoveUntil(
                    MaterialWithModalsPageRoute(
                      builder: (context) => HomeNavigatorControllerProvider(
                        navigatorState: _navigatorKey,
                        popFunction: widget.popFunction,
                        child: HomeScreen(
                          popFunction: widget.popFunction,
                          doPayment: widget.doPayment,
                          openActionSheet: widget.openActionSheet,
                        ),
                      ),
                    ),
                    (route) => false,
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}

class HomeNavigatorControllerProvider extends InheritedWidget {
  final GlobalKey<NavigatorState> navigatorState;
  final VoidCallback popFunction;

  const HomeNavigatorControllerProvider({
    super.key,
    required super.child,
    required this.navigatorState,
    required this.popFunction,
  });

  static HomeNavigatorControllerProvider of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<HomeNavigatorControllerProvider>();
    assert(result != null, 'No HomeNavigatorControllerProvider found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(HomeNavigatorControllerProvider oldWidget) => false;
}
