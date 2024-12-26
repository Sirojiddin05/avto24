import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';

class GetLocationParamEntity {
  const GetLocationParamEntity({
    this.isFavourite = false,
    this.powerType = const [],
    this.connectorType = const [],
    this.locationStatuses = const [],
    this.petrolTypes = const [],
    this.otherFuelTypes = const [],
    this.isOpen = false,
    this.facilities = const [],
    this.isOpen_24_7 = false,
    this.next = '',
    this.searchPattern = '',
    this.longitude = -1,
    this.latitude = -1,
  });

  final bool isFavourite;
  final List<int> powerType;
  final List<int> connectorType;
  final List<String> locationStatuses;
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;
  final String searchPattern;
  final String next;
  final double longitude;
  final double latitude;
  final bool isOpen;
  final bool isOpen_24_7;
  final List<int> facilities;

  Map<String, dynamic> toJson() {
    Map<String, dynamic> params = {};
    if (isFavourite) params.putIfAbsent('is_favorite', () => isFavourite);
    if (locationStatuses.isNotEmpty) {
      for (var status in locationStatuses) {
        params.putIfAbsent(status, () => true);
      }
    }
    if (searchPattern.isNotEmpty) {
      params.putIfAbsent('search', () => searchPattern);
    }
    if (longitude != -1 && latitude != -1) {
      params.putIfAbsent('user_latitude', () => latitude);
      params.putIfAbsent('user_longitude', () => longitude);
    }
    if (powerType.isNotEmpty) {
      String power = powerType.join(', ');
      params.putIfAbsent('max_electric_powers', () => power);
    }
    if (connectorType.isNotEmpty) {
      String connector = connectorType.join(', ');
      params.putIfAbsent('type_connection', () => connector);
    }
    if (petrolTypes.isNotEmpty) {
      String petrolType = petrolTypes.join(', ');
      params.putIfAbsent('fuel_types', () => petrolType);
    }
    if (otherFuelTypes.isNotEmpty) {
      final otherFuels = [...otherFuelTypes];
      otherFuels.remove(OtherFuelTypes.chargingStations.key);
      String otherFuelType = otherFuels.join(', ');
      if (params.containsKey('fuel_types')) {
        otherFuelType = params['fuel_types'] + ', ' + otherFuelType;
      }
      params.remove('fuel_types');
      params.putIfAbsent('fuel_types', () => otherFuelType);
    }
    if (otherFuelTypes.contains(OtherFuelTypes.chargingStations.key)) {
      params.putIfAbsent('show_charge_stations', () => true);
    }
    if (isOpen) {
      params.putIfAbsent('is_open', () => isOpen);
    }
    if (isOpen_24_7) {
      params.putIfAbsent('is_open_24_7', () => isOpen_24_7);
    }
    if (facilities.isNotEmpty) {
      String facility = facilities.join(',');
      params.putIfAbsent('facilities', () => facility);
    }
    return params;
  }

  String paramsAsString() {
    final json = toJson();
    final keys = json.keys.toList();
    final values = json.values.toList();
    String params = '';
    for (int i = 0; i < keys.length; i++) {
      if (i != 0) params += '&';
      params += '${keys[i]}=${values[i]}';
    }
    return params;
  }
}
