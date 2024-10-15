// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FuelModel _$FuelModelFromJson(Map<String, dynamic> json) => FuelModel(
      price: json['price'] as String? ?? '',
      typeFuel: json['type_fuel'] as String? ?? '',
      typePrice: json['type_price'] as String? ?? '',
    );

Map<String, dynamic> _$FuelModelToJson(FuelModel instance) => <String, dynamic>{
      'type_fuel': instance.typeFuel,
      'price': instance.price,
      'type_price': instance.typePrice,
    };
