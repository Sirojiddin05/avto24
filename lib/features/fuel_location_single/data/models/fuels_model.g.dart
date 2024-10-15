// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuels_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FuelsModel _$FuelsModelFromJson(Map<String, dynamic> json) => FuelsModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      available: json['available'] as bool? ?? false,
      lastConfirmedAt: json['last_confirmed_at'] as String? ?? '',
      price: (json['price'] as num?)?.toInt() ?? -1,
      type: json['type'] as String? ?? '',
      typePrice: json['type_price'] as String? ?? '',
    );

Map<String, dynamic> _$FuelsModelToJson(FuelsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'price': instance.price,
      'type_price': instance.typePrice,
      'available': instance.available,
      'last_confirmed_at': instance.lastConfirmedAt,
    };
