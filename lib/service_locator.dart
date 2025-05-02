import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/network/dio_settings.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/streams/like_stream.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/charge_locations_db_helper.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/fuel_locations_db_helper.dart';
import 'package:avto_24_navigator_package/core/util/db_helpers/pin_images_db_helper.dart';
import 'package:avto_24_navigator_package/features/authorization/data/datasources/authentication_datasource.dart';
import 'package:avto_24_navigator_package/features/authorization/data/datasources/sign_in_datasource.dart';
import 'package:avto_24_navigator_package/features/authorization/data/repositories_impl/authentication_repository_impl.dart';
import 'package:avto_24_navigator_package/features/authorization/data/repositories_impl/sign_in_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/datasources/appeal_datasource.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/datasources/charge_location_single_datasource.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/repository_imlp/appeal_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/repository_imlp/charge_location_single_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/datasource/charging_process_datasource.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/datasource/transaction_history_datasource.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/repositories_impl/charging_process_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/repositories_impl/transaction_history_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/about_us_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/connector_types_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/facilities_data_source.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/location_filter_key_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/notifications_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/power_groups_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/search_history_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/send_contact_detail_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/socket_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/datasources/third_party_party_systems_auth_datasource.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/about_us_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/connector_types_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/facilities_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/location_filter_key_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/notifications_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/power_groups_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/search_history_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/send_contact_detail_impl.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/socket_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/fuel_payment_data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/review_data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/fuel_payment_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_payment_repository.dart';
import 'package:avto_24_navigator_package/features/list/data/datasources/charge_locations_data_source.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/map/data/datasource/map_local_data_source.dart';
import 'package:avto_24_navigator_package/features/map/data/datasource/map_remote_data_source.dart';
import 'package:avto_24_navigator_package/features/map/data/repositories_impl/map_repository_impl.dart';
import 'package:avto_24_navigator_package/features/navigation/data/datasources/instructions_datasource.dart';
import 'package:avto_24_navigator_package/features/navigation/data/datasources/version_check_datasource.dart';
import 'package:avto_24_navigator_package/features/navigation/data/repositories_impl/instructions_repository_impl.dart';
import 'package:avto_24_navigator_package/features/navigation/data/repositories_impl/version_check_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/data/datasources/car_brands_datasource.dart';
import 'package:avto_24_navigator_package/features/profile/data/datasources/cars_datasource.dart';
import 'package:avto_24_navigator_package/features/profile/data/datasources/change_language_datasource.dart';
import 'package:avto_24_navigator_package/features/profile/data/datasources/payments_data_source.dart';
import 'package:avto_24_navigator_package/features/profile/data/datasources/profile_datasource.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/car_brands_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/cars_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/change_language_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/payments_repository_impl.dart';
import 'package:avto_24_navigator_package/features/profile/data/repositories_impl/profile_repository_impl.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

final navigatorServiceLocator = GetIt.asNewInstance();
const secureStorage = FlutterSecureStorage();

Future<void> setupLocator() async {
  await StorageRepository.getInstance();
  navigatorServiceLocator.registerLazySingleton(() => DioSettings());
  navigatorServiceLocator.registerLazySingleton(() => ChargeLocationsDbHelper());
  navigatorServiceLocator.registerLazySingleton(() => FuelLocationsDbHelper());
  navigatorServiceLocator.registerLazySingleton(() => PinImagesDbHelper());
  navigatorServiceLocator.registerLazySingleton(
      () => ThirdPartySystemsAuthDataSourceImpl(dio: navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerFactory(() => AuthenticationDatasourceImpl(dio: navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerFactory(() => AuthenticationRepositoryImpl(navigatorServiceLocator<AuthenticationDatasourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(
    () => SignInDataSourceImpl(
      navigatorServiceLocator<DioSettings>().dio,
      navigatorServiceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  navigatorServiceLocator
      .registerLazySingleton(() => SignInRepositoryImpl(navigatorServiceLocator<SignInDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(
    () => ProfileDatasourceImpl(
      navigatorServiceLocator<DioSettings>().dio,
      navigatorServiceLocator<DioSettings>().iWattDio,
      navigatorServiceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  navigatorServiceLocator
      .registerLazySingleton(() => ProfileRepositoryImpl(navigatorServiceLocator<ProfileDatasourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => ConnectorTypesDataSourceImpl(navigatorServiceLocator<DioSettings>().iWattDio));
  navigatorServiceLocator.registerLazySingleton(
    () => ConnectorTypesRepositoryImpl(navigatorServiceLocator<ConnectorTypesDataSourceImpl>()),
  );
  navigatorServiceLocator
      .registerLazySingleton(() => PowerTypesDataSourceImpl(navigatorServiceLocator<DioSettings>().iWattDio));
  navigatorServiceLocator
      .registerLazySingleton(() => PowerTypesRepositoryImpl(navigatorServiceLocator<PowerTypesDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(
    () => MapRemoteDataSourceImpl(
      navigatorServiceLocator<DioSettings>().dio,
      navigatorServiceLocator<DioSettings>().iWattDio,
    ),
  );
  navigatorServiceLocator.registerLazySingleton(
    () => MapLocalDataSourceImpl(
      navigatorServiceLocator<ChargeLocationsDbHelper>(),
      navigatorServiceLocator<FuelLocationsDbHelper>(),
    ),
  );
  navigatorServiceLocator.registerLazySingleton(
    () => MapRepositoryImpl(
      navigatorServiceLocator<MapRemoteDataSourceImpl>(),
      navigatorServiceLocator<MapLocalDataSourceImpl>(),
    ),
  );
  navigatorServiceLocator
      .registerLazySingleton(() => LocationsDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => LocationsRepositoryImpl(navigatorServiceLocator<LocationsDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => VersionCheckDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => VersionCheckRepositoryImpl(navigatorServiceLocator<VersionCheckDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => SearchHistoryDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => SearchHistoryRepositoryImpl(navigatorServiceLocator<SearchHistoryDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => AboutUsDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => AboutUsRepositoryImpl(navigatorServiceLocator<AboutUsDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => NotificationDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => NotificationsRepositoryImpl(navigatorServiceLocator<NotificationDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => ChangeLanguageDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator.registerLazySingleton(
      () => ChangeLanguageRepositoryImpl(navigatorServiceLocator<ChangeLanguageDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(() => CarsDatasourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => CarsRepositoryImpl(navigatorServiceLocator<CarsDatasourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => CarBrandsDatasourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => CarBrandsRepositoryImpl(navigatorServiceLocator<CarBrandsDatasourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(() => ChargeLocationSingleDataSourceImpl(
      navigatorServiceLocator<DioSettings>().iWattDio, navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator.registerLazySingleton(
      () => ChargeLocationSingleRepositoryImpl(navigatorServiceLocator<ChargeLocationSingleDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(
    () => ChargeLocationAppealDataSourceImpl(
      navigatorServiceLocator<DioSettings>().dio,
      navigatorServiceLocator<DioSettings>().iWattDio,
      navigatorServiceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  navigatorServiceLocator.registerLazySingleton(
      () => ChargeLocationAppealRepositoryImpl(navigatorServiceLocator<ChargeLocationAppealDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(() => SocketDataSourceImpl());
  navigatorServiceLocator
      .registerLazySingleton(() => SocketRepositoryImpl(navigatorServiceLocator<SocketDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton(
    () => ChargingProcessDataSourceImpl(
      navigatorServiceLocator<DioSettings>().iWattDio,
      navigatorServiceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  navigatorServiceLocator.registerLazySingleton(
    () => ChargingProcessRepositoryImpl(navigatorServiceLocator<ChargingProcessDataSourceImpl>()),
  );
  navigatorServiceLocator
      .registerLazySingleton(() => LocationFilterKeyDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator.registerLazySingleton(
    () => LocationFilterKeyRepositoryImpl(navigatorServiceLocator<LocationFilterKeyDataSourceImpl>()),
  );
  navigatorServiceLocator.registerLazySingleton(
    () => ReviewDataSourceImpl(
      navigatorServiceLocator<DioSettings>().reviewDio(),
      navigatorServiceLocator<DioSettings>().reviewDio(baseUrl: AppConstants.commetaProdUrlCdnReview),
      navigatorServiceLocator<DioSettings>().reviewDio(baseUrl: AppConstants.commetaProdUrlCommon),
      navigatorServiceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  navigatorServiceLocator
      .registerLazySingleton(() => ReviewRepositoryImpl(navigatorServiceLocator<ReviewDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton<LikeStream>(() => LikeStream());
  navigatorServiceLocator
      .registerLazySingleton(() => FuelLocationSingleDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator.registerLazySingleton(
      () => FuelLocationSingleRepositoryImpl(navigatorServiceLocator<FuelLocationSingleDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => FacilitiesDataSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => FacilitiesRepositoryImpl(navigatorServiceLocator<FacilitiesDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => SendContactSourceImpl(navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => SendContactRepositoryImpl(navigatorServiceLocator<SendContactSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => IWattInstructionsDataSourceImpl(navigatorServiceLocator<DioSettings>().iWattDio));
  navigatorServiceLocator.registerLazySingleton(
      () => IWattInstructionsRepositoryImpl(navigatorServiceLocator<IWattInstructionsDataSourceImpl>()));
  navigatorServiceLocator
      .registerLazySingleton(() => PaymentDataSourceImpl(dio: navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator
      .registerLazySingleton(() => PaymentRepositoryImpl(navigatorServiceLocator<PaymentDataSourceImpl>()));
  navigatorServiceLocator.registerLazySingleton<FuelPaymentDataSource>(
      () => FuelPaymentDataSourceImpl(dio: navigatorServiceLocator<DioSettings>().dio));
  navigatorServiceLocator.registerLazySingleton<FuelPaymentRepository>(
      () => FuelPaymentRepositoryImpl(navigatorServiceLocator<FuelPaymentDataSource>()));
  navigatorServiceLocator
      .registerLazySingleton(() => TransactionHistoryDatasourceImpl(navigatorServiceLocator<DioSettings>().iWattDio));
  navigatorServiceLocator.registerLazySingleton(
      () => TransactionHistoryRepositoryImpl(navigatorServiceLocator<TransactionHistoryDatasourceImpl>()));
}

Future resetLocator() async {
  await navigatorServiceLocator.reset();
  await setupLocator();
}
