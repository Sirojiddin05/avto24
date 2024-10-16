// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuel_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FuelLocationModel _$FuelLocationModelFromJson(Map<String, dynamic> json) =>
    FuelLocationModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      name: json['name'] as String? ?? '',
      legalName: json['legal_name'] as String? ?? '',
      logo: json['logo'] as String? ?? '',
      address: json['address'] as String? ?? '',
      isOpenNow: json['is_open_now'] as bool? ?? false,
      isOpen_24_7: json['is_open_24_7'] as bool? ?? false,
      longitude: json['longitude'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      fuels: (json['fuels'] as List<dynamic>?)
              ?.map((e) => const FuelListConverter()
                  .fromJson(e as Map<String, dynamic>?))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$FuelLocationModelToJson(FuelLocationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'legal_name': instance.legalName,
      'logo': instance.logo,
      'address': instance.address,
      'is_open_now': instance.isOpenNow,
      'is_open_24_7': instance.isOpen_24_7,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'fuels': instance.fuels.map(const FuelListConverter().toJson).toList(),
    };
