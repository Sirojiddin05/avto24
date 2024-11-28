// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'changed_fuel_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangedFuelDataModel _$ChangedFuelDataModelFromJson(
        Map<String, dynamic> json) =>
    ChangedFuelDataModel(
      fuel: (json['fuel'] as num?)?.toInt() ?? -1,
      available: json['available'] as bool?,
      price: (json['price'] as num?)?.toInt() ?? -1,
    );

Map<String, dynamic> _$ChangedFuelDataModelToJson(
        ChangedFuelDataModel instance) =>
    <String, dynamic>{
      'fuel': instance.fuel,
      'available': instance.available,
      'price': instance.price,
    };
