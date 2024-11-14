// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'charge_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChargeLocationModel _$ChargeLocationModelFromJson(Map<String, dynamic> json) =>
    ChargeLocationModel(
      longitude: json['longitude'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      id: (json['id'] as num?)?.toInt() ?? -1,
      address: json['address'] as String? ?? '',
      connectorsCount: (json['connectors_count'] as num?)?.toInt() ?? 0,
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
      locationAppearance: json['location_appearance'] as String? ?? '',
      status: (json['status'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      vendor: json['vendor'] == null
          ? const VendorEntity()
          : const VendorConverter()
              .fromJson(json['vendor'] as Map<String, dynamic>),
      commonStationId: (json['common_station_id'] as num?)?.toInt() ?? -1,
    );

Map<String, dynamic> _$ChargeLocationModelToJson(
        ChargeLocationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'connectors_count': instance.connectorsCount,
      'connectors_status': instance.connectorsStatus,
      'location_name': instance.locationName,
      'distance': instance.distance,
      'is_favorite': instance.isFavorite,
      'max_electric_powers': instance.maxElectricPowers,
      'logo': instance.logo,
      'chargers_count': instance.chargersCount,
      'location_appearance': instance.locationAppearance,
      'status': instance.status,
      'vendor': const VendorConverter().toJson(instance.vendor),
      'common_station_id': instance.commonStationId,
    };
