// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FuelModel _$FuelModelFromJson(Map<String, dynamic> json) => FuelModel(
      price: json['price'] as num? ?? -1,
      cheapest: json['cheapest'] as bool? ?? false,
      discount: json['discount'] as bool? ?? false,
    );

Map<String, dynamic> _$FuelModelToJson(FuelModel instance) => <String, dynamic>{
      'price': instance.price,
      'cheapest': instance.cheapest,
      'discount': instance.discount,
    };
