import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_list_entity.dart';

class FuelLocationEntity {
  final int id;
  final String name;
  final String legalName;
  final String logo;
  final String address;
  final bool isOpenNow;
  final bool isOpen_24_7;
  final double longitude;
  final double latitude;
  @FuelListConverter()
  final FuelListEntity fuels;
  final String locationAppearance;
  final double distance;

  const FuelLocationEntity({
    this.id = -1,
    this.name = '',
    this.legalName = '',
    this.logo = '',
    this.address = '',
    this.isOpenNow = false,
    this.isOpen_24_7 = false,
    this.longitude = -1,
    this.latitude = -1,
    this.distance = -1,
    this.locationAppearance = '',
    this.fuels = const FuelListEntity(),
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
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
    };
  }

  FuelLocationEntity copyWith({
    int? id,
    String? name,
    String? legalName,
    String? logo,
    String? address,
    bool? isOpenNow,
    bool? isOpen_24_7,
    double? longitude,
    double? latitude,
    FuelListEntity? fuels,
    String? locationAppearance,
    double? distance,
  }) {
    return FuelLocationEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      legalName: legalName ?? this.legalName,
      logo: logo ?? this.logo,
      address: address ?? this.address,
      isOpenNow: isOpenNow ?? this.isOpenNow,
      isOpen_24_7: isOpen_24_7 ?? this.isOpen_24_7,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      fuels: fuels ?? this.fuels,
      locationAppearance: locationAppearance ?? this.locationAppearance,
      distance: distance ?? this.distance,
    );
  }
}
