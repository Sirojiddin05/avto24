class StorageKeys {
  StorageKeys._();

  static const caCert = 'ca_cert.pem';
  static const clientCert = 'client_cert';
  static const clientKey = 'client_key';

  static const accessToken = 'access_token';
  static const refreshToken = 'refresh_token';
  static const commetaAccessToken = 'commeta_access_token';
  static const commetaRefreshToken = 'commeta_refresh_token';
  static const iWattAccessToken = 'i_watt_access_token';
  static const iWattRefreshToken = 'i_watt_refresh_token';
  static const encryptionKey = 'ENCRYPTION_KEY';
  static const lastTokenRefreshTime = 'last_token_refresh_time';

  static const onBoarding = 'on_boarding';
  static const currentLanguage = 'language';
  static const themeMode = 'theme_mode';
  static const latitude = 'lat';
  static const longitude = 'long';
  static const isRegisteredOnce = 'is_registered_once';
  static const currentAppVersion = 'current_app_version';
  static const carOnMap = 'car_on_map';
  static const versionFeatures = 'version_features';
  static const changedFuelTypes = 'changed_fuel_types_';

  static const locationsLastFetch = 'locations_last_fetch';
  static const createdLocationsLastFetch = 'created_locations_last_fetch';
  static const updatedLocationsLastFetch = 'updated_locations_last_fetch';
  static const deletedLocationsLastFetch = 'deleted_locations_last_fetch';

  static const filteredPetrolTypes = 'filtered_petrol_types';
  static const filteredOtherFuelTypes = 'filtered_other_fuel_types';
  static const filteredConnectors = 'filtered_connectors';
  static const filteredPowerTypes = 'filtered_power_types';

  static const vendorScanned = 'vendor_scanned';
  static const locationScanned = 'location_scanned';

  static const chargeLocationDb = 'charge_locations.db';
  static const chargeLocationsTable = 'charge_locations';
  static const fuelLocationsDb = 'fuel_locations.db';
  static const fuelLocationsTable = 'fuel_locations';
  static const locationPinsDb = 'location_pins.db';
  static const locationPinsTable = 'location_pins';
}
