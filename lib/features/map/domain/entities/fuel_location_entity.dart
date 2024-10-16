import 'package:i_watt_app/features/map/domain/entities/fuel_list_entity.dart';

class FuelLocationEntity {
  final int id;
  final String name;
  final String legalName;
  final String logo;
  final String address;
  final bool isOpenNow;
  final bool isOpen_24_7;
  final String longitude;
  final String latitude;
  @FuelListConverter()
  final List<FuelListEntity> fuels;
  final String locationAppearance;

  const FuelLocationEntity({
    this.id = -1,
    this.name = '',
    this.legalName = '',
    this.logo = '',
    this.address = '',
    this.isOpenNow = false,
    this.isOpen_24_7 = false,
    this.longitude = '',
    this.latitude = '',
    this.locationAppearance = '',
    this.fuels = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'legal_name': name,
      'location_appearance': locationAppearance,
      'address': address,
      'is_open_now': isOpenNow ? 1 : 0,
      'is_open_24_7': isOpen_24_7 ? 1 : 0,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
