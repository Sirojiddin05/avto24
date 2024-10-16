// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuel_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FuelListModel _$FuelListModelFromJson(Map<String, dynamic> json) =>
    FuelListModel(
      petrol: json['petrol'] == null
          ? const FuelEntity()
          : const FuelConverter()
              .fromJson(json['petrol'] as Map<String, dynamic>?),
      methane: json['methane'] == null
          ? const FuelEntity()
          : const FuelConverter()
              .fromJson(json['methane'] as Map<String, dynamic>?),
      diesel: json['diesel'] == null
          ? const FuelEntity()
          : const FuelConverter()
              .fromJson(json['diesel'] as Map<String, dynamic>?),
      propane: json['propane'] == null
          ? const FuelEntity()
          : const FuelConverter()
              .fromJson(json['propane'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$FuelListModelToJson(FuelListModel instance) =>
    <String, dynamic>{
      'petrol': const FuelConverter().toJson(instance.petrol),
      'methane': const FuelConverter().toJson(instance.methane),
      'propane': const FuelConverter().toJson(instance.propane),
      'diesel': const FuelConverter().toJson(instance.diesel),
    };
