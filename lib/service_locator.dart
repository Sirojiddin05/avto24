import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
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
import 'package:avto_24_navigator_package/features/fuel_location_single/data/datasources/review_data_source.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/review_repository_impl.dart';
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

final serviceLocator = GetIt.I;
const secureStorage = FlutterSecureStorage();

Future<void> setupLocator() async {
  await StorageRepository.getInstance();
  serviceLocator.registerLazySingleton(() => DioSettings());
  serviceLocator.registerLazySingleton(() => ChargeLocationsDbHelper());
  serviceLocator.registerLazySingleton(() => FuelLocationsDbHelper());
  serviceLocator.registerLazySingleton(() => PinImagesDbHelper());
  serviceLocator
      .registerLazySingleton(() => ThirdPartySystemsAuthDataSourceImpl(dio: serviceLocator<DioSettings>().dio));
  serviceLocator.registerFactory(() => AuthenticationDatasourceImpl(dio: serviceLocator<DioSettings>().dio));
  serviceLocator.registerFactory(() => AuthenticationRepositoryImpl(serviceLocator<AuthenticationDatasourceImpl>()));
  serviceLocator.registerLazySingleton(
    () => SignInDataSourceImpl(
      serviceLocator<DioSettings>().dio,
      serviceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  serviceLocator.registerLazySingleton(() => SignInRepositoryImpl(serviceLocator<SignInDataSourceImpl>()));
  serviceLocator.registerLazySingleton(
    () => ProfileDatasourceImpl(
      serviceLocator<DioSettings>().dio,
      serviceLocator<DioSettings>().iWattDio,
      serviceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  serviceLocator.registerLazySingleton(() => ProfileRepositoryImpl(serviceLocator<ProfileDatasourceImpl>()));
  serviceLocator.registerLazySingleton(() => ConnectorTypesDataSourceImpl(serviceLocator<DioSettings>().iWattDio));
  serviceLocator.registerLazySingleton(
    () => ConnectorTypesRepositoryImpl(serviceLocator<ConnectorTypesDataSourceImpl>()),
  );
  serviceLocator.registerLazySingleton(() => PowerTypesDataSourceImpl(serviceLocator<DioSettings>().iWattDio));
  serviceLocator.registerLazySingleton(() => PowerTypesRepositoryImpl(serviceLocator<PowerTypesDataSourceImpl>()));
  serviceLocator.registerLazySingleton(
    () => MapRemoteDataSourceImpl(
      serviceLocator<DioSettings>().dio,
      serviceLocator<DioSettings>().iWattDio,
    ),
  );
  serviceLocator.registerLazySingleton(
    () => MapLocalDataSourceImpl(
      serviceLocator<ChargeLocationsDbHelper>(),
      serviceLocator<FuelLocationsDbHelper>(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => MapRepositoryImpl(
      serviceLocator<MapRemoteDataSourceImpl>(),
      serviceLocator<MapLocalDataSourceImpl>(),
    ),
  );
  serviceLocator.registerLazySingleton(() => LocationsDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => LocationsRepositoryImpl(serviceLocator<LocationsDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => VersionCheckDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => VersionCheckRepositoryImpl(serviceLocator<VersionCheckDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => SearchHistoryDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator
      .registerLazySingleton(() => SearchHistoryRepositoryImpl(serviceLocator<SearchHistoryDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => AboutUsDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => AboutUsRepositoryImpl(serviceLocator<AboutUsDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => NotificationDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => NotificationsRepositoryImpl(serviceLocator<NotificationDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => ChangeLanguageDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator
      .registerLazySingleton(() => ChangeLanguageRepositoryImpl(serviceLocator<ChangeLanguageDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => CarsDatasourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => CarsRepositoryImpl(serviceLocator<CarsDatasourceImpl>()));
  serviceLocator.registerLazySingleton(() => CarBrandsDatasourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => CarBrandsRepositoryImpl(serviceLocator<CarBrandsDatasourceImpl>()));
  serviceLocator.registerLazySingleton(() =>
      ChargeLocationSingleDataSourceImpl(serviceLocator<DioSettings>().iWattDio, serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(
      () => ChargeLocationSingleRepositoryImpl(serviceLocator<ChargeLocationSingleDataSourceImpl>()));
  serviceLocator.registerLazySingleton(
    () => ChargeLocationAppealDataSourceImpl(
      serviceLocator<DioSettings>().dio,
      serviceLocator<DioSettings>().iWattDio,
      serviceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  serviceLocator.registerLazySingleton(
      () => ChargeLocationAppealRepositoryImpl(serviceLocator<ChargeLocationAppealDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => SocketDataSourceImpl());
  serviceLocator.registerLazySingleton(() => SocketRepositoryImpl(serviceLocator<SocketDataSourceImpl>()));
  serviceLocator.registerLazySingleton(
    () => ChargingProcessDataSourceImpl(
      serviceLocator<DioSettings>().iWattDio,
      serviceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  serviceLocator.registerLazySingleton(
    () => ChargingProcessRepositoryImpl(serviceLocator<ChargingProcessDataSourceImpl>()),
  );
  serviceLocator.registerLazySingleton(() => LocationFilterKeyDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(
    () => LocationFilterKeyRepositoryImpl(serviceLocator<LocationFilterKeyDataSourceImpl>()),
  );
  serviceLocator.registerLazySingleton(
    () => ReviewDataSourceImpl(
      serviceLocator<DioSettings>().reviewDio(),
      serviceLocator<DioSettings>().reviewDio(baseUrl: AppConstants.commetaProdUrlCdnReview),
      serviceLocator<DioSettings>().reviewDio(baseUrl: AppConstants.commetaProdUrlCommon),
      serviceLocator<ThirdPartySystemsAuthDataSourceImpl>(),
    ),
  );
  serviceLocator.registerLazySingleton(() => ReviewRepositoryImpl(serviceLocator<ReviewDataSourceImpl>()));
  serviceLocator.registerLazySingleton<LikeStream>(() => LikeStream());
  serviceLocator.registerLazySingleton(() => FuelLocationSingleDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(
      () => FuelLocationSingleRepositoryImpl(serviceLocator<FuelLocationSingleDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => FacilitiesDataSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => FacilitiesRepositoryImpl(serviceLocator<FacilitiesDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => SendContactSourceImpl(serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => SendContactRepositoryImpl(serviceLocator<SendContactSourceImpl>()));
  serviceLocator.registerLazySingleton(() => IWattInstructionsDataSourceImpl(serviceLocator<DioSettings>().iWattDio));
  serviceLocator
      .registerLazySingleton(() => IWattInstructionsRepositoryImpl(serviceLocator<IWattInstructionsDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => PaymentDataSourceImpl(dio: serviceLocator<DioSettings>().dio));
  serviceLocator.registerLazySingleton(() => PaymentRepositoryImpl(serviceLocator<PaymentDataSourceImpl>()));
  serviceLocator.registerLazySingleton(() => TransactionHistoryDatasourceImpl(serviceLocator<DioSettings>().iWattDio));
  serviceLocator.registerLazySingleton(
      () => TransactionHistoryRepositoryImpl(serviceLocator<TransactionHistoryDatasourceImpl>()));
}

Future resetLocator() async {
  await serviceLocator.reset();
  await setupLocator();
}
