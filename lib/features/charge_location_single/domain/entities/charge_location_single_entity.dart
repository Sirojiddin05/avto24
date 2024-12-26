import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/charger_entity.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/vendor_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';

class ChargeLocationSingleEntity {
  final int id;
  final String name;
  final double distance;
  final String address;
  @ChargerConverter()
  final List<ChargerEntity> chargers;
  final bool isFavorite;
  @VendorConverter()
  final VendorEntity vendor;
  @IdNameConverter()
  final List<IdNameEntity> facilities;
  final String latitude;
  final String longitude;
  final int commonStationId;
  final String sharhId;
  final int reviewCount;
  final String rating;
  final String lastOpenAt;
  final String lastOpenInfoSource;

  const ChargeLocationSingleEntity({
    this.id = -1,
    this.name = '',
    this.distance = -1,
    this.address = '',
    this.chargers = const [],
    this.isFavorite = false,
    this.vendor = const VendorEntity(),
    this.facilities = const [],
    this.latitude = '',
    this.longitude = '',
    this.commonStationId = -1,
    this.sharhId = '',
    this.reviewCount = -1,
    this.rating = '',
    this.lastOpenAt = '',
    this.lastOpenInfoSource = '',
  });

  ChargeLocationSingleEntity copyWith({
    int? id,
    String? name,
    double? distance,
    String? address,
    List<ChargerEntity>? chargers,
    bool? isFavorite,
    VendorEntity? vendor,
    List<IdNameEntity>? facilities,
    String? latitude,
    String? longitude,
    int? commonStationId,
    String? sharhId,
    int? reviewCount,
    String? rating,
    String? lastOpenAt,
    String? lastOpenInfoSource,
  }) {
    return ChargeLocationSingleEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      distance: distance ?? this.distance,
      address: address ?? this.address,
      chargers: chargers ?? this.chargers,
      isFavorite: isFavorite ?? this.isFavorite,
      vendor: vendor ?? this.vendor,
      facilities: facilities ?? this.facilities,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      commonStationId: commonStationId ?? this.commonStationId,
      sharhId: sharhId ?? this.sharhId,
      reviewCount: reviewCount ?? this.reviewCount,
      rating: rating ?? this.rating,
      lastOpenAt: lastOpenAt ?? this.lastOpenAt,
      lastOpenInfoSource: lastOpenInfoSource ?? this.lastOpenInfoSource,
    );
  }
}
