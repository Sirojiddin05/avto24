class GetFuelLocationsParams {
  final bool isOpenNow;
  final bool isOpen_24_7;
  final List<int> facilities;
  final List<String> locationStatuses;
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;

  const GetFuelLocationsParams({
    this.isOpenNow = false,
    this.isOpen_24_7 = false,
    this.facilities = const [],
    this.petrolTypes = const [],
    this.otherFuelTypes = const [],
    this.locationStatuses = const [],
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> params = {};
    if (locationStatuses.isNotEmpty) {
      for (var status in locationStatuses) {
        params.putIfAbsent(status, () => true);
      }
    }
    if (petrolTypes.isNotEmpty) {
      String petrolType = petrolTypes.join(',');
      params.putIfAbsent('fuel_types', () => petrolType);
    }
    if (otherFuelTypes.isNotEmpty) {
      String otherFuelType = otherFuelTypes.join(',');
      if (params.containsKey('fuel_types')) {
        otherFuelType = params['fuel_types'] + ',' + otherFuelType;
      }
      params.remove('fuel_types');
      params.putIfAbsent('fuel_types', () => otherFuelType);
    }
    if (!(isOpenNow && isOpen_24_7)) {
      if (isOpenNow) params.putIfAbsent('is_open', () => isOpenNow);
      if (isOpen_24_7) params.putIfAbsent('is_open_24_7', () => isOpen_24_7);
    }
    if (facilities.isNotEmpty) {
      String facility = facilities.join(', ');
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
