// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      longitude: json['longitude'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      id: (json['id'] as num?)?.toInt() ?? -1,
      address: json['address'] as String? ?? '',
      connectorsCount: (json['connectors_count'] as num?)?.toInt() ?? -1,
      connectorsStatus: (json['connectors_status'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      distance: (json['distance'] as num?)?.toDouble() ?? -1,
      locationName: json['location_name'] as String? ?? '',
      isFavorite: json['is_favorite'] as bool? ?? false,
      chargersCount: (json['chargers_count'] as num?)?.toInt() ?? -1,
      logo: json['logo'] as String? ?? '',
      maxElectricPowers: (json['max_electric_powers'] as List<dynamic>?)
              ?.map((e) => e as num)
              .toList() ??
          const [],
      vendor: json['vendor'] == null
          ? const VendorEntity()
          : const VendorConverter()
              .fromJson(json['vendor'] as Map<String, dynamic>),
      commonStationId: (json['common_station_id'] as num?)?.toInt() ?? -1,
      fuels:
          (json['fuels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      isOpen_24_7: json['is_open_24_7'] as bool? ?? false,
      isOpenNow: json['is_open_now'] as bool? ?? false,
      legalName: json['legal_name'] as String? ?? '',
      name: json['name'] as String? ?? '',
      spotsCount: (json['spots_count'] as num?)?.toInt() ?? -1,
      type: json['type'] as String? ?? '',
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'id': instance.id,
      'is_open_now': instance.isOpenNow,
      'is_open_24_7': instance.isOpen_24_7,
      'vendor': const VendorConverter().toJson(instance.vendor),
      'location_name': instance.locationName,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'logo': instance.logo,
      'max_electric_powers': instance.maxElectricPowers,
      'chargers_count': instance.chargersCount,
      'distance': instance.distance,
      'connectors_count': instance.connectorsCount,
      'connectors_status': instance.connectorsStatus,
      'is_favorite': instance.isFavorite,
      'common_station_id': instance.commonStationId,
      'name': instance.name,
      'spots_count': instance.spotsCount,
      'legal_name': instance.legalName,
      'fuels': instance.fuels,
    };
