import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/vendor_entity.dart';

class LocationEntity {
  const LocationEntity({
    this.type = '',
    this.id = -1,
    this.isOpenNow = false,
    this.isOpen_24_7 = false,
    this.locationName = '',
    this.latitude = '',
    this.longitude = '',
    this.vendor = const VendorEntity(),
    this.address = '',
    this.logo = '',
    this.maxElectricPowers = const [],
    this.chargersCount = -1,
    this.distance = -1,
    this.connectorsCount = -1,
    this.connectorsStatus = const [],
    this.isFavorite = false,
    this.commonStationId = -1,
    this.name = '',
    this.spotsCount = -1,
    this.legalName = '',
    this.fuels = const [],
  });

  final String type;
  final int id;
  final bool isOpenNow;
  final bool isOpen_24_7;
  @VendorConverter()
  final VendorEntity vendor;
  final String locationName;
  final String latitude;
  final String longitude;
  final String address;
  final String logo;
  final List<num> maxElectricPowers;
  final int chargersCount;
  final double distance;
  final int connectorsCount;
  final List<String> connectorsStatus;
  final bool isFavorite;
  final int commonStationId;
  final String name;
  final int spotsCount;
  final String legalName;
  final List<String> fuels;

  LocationEntity copyWith({
    String? type,
    int? id,
    bool? isOpenNow,
    bool? isOpen_24_7,
    VendorEntity? vendor,
    String? locationName,
    String? latitude,
    String? longitude,
    String? address,
    String? logo,
    List<num>? maxElectricPowers,
    int? chargersCount,
    double? distance,
    int? connectorsCount,
    List<String>? connectorsStatus,
    bool? isFavorite,
    int? commonStationId,
    String? name,
    int? spotsCount,
    String? legalName,
    List<String>? fuels,
  }) {
    return LocationEntity(
      type: type ?? this.type,
      id: id ?? this.id,
      isOpenNow: isOpenNow ?? this.isOpenNow,
      isOpen_24_7: isOpen_24_7 ?? this.isOpen_24_7,
      vendor: vendor ?? this.vendor,
      locationName: locationName ?? this.locationName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      logo: logo ?? this.logo,
      maxElectricPowers: maxElectricPowers ?? this.maxElectricPowers,
      chargersCount: chargersCount ?? this.chargersCount,
      distance: distance ?? this.distance,
      connectorsCount: connectorsCount ?? this.connectorsCount,
      connectorsStatus: connectorsStatus ?? this.connectorsStatus,
      isFavorite: isFavorite ?? this.isFavorite,
      commonStationId: commonStationId ?? this.commonStationId,
      name: name ?? this.name,
      spotsCount: spotsCount ?? this.spotsCount,
      legalName: legalName ?? this.legalName,
      fuels: fuels ?? this.fuels,
    );
  }
}
