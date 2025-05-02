// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'station_column_fuel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StationColumnFuelModel _$StationColumnFuelModelFromJson(Map<String, dynamic> json) => StationColumnFuelModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      multiCardName: json['multi_card_name'] as String? ?? '',
      barSize: (json['bar_size'] as num?)?.toInt() ?? -1,
      fuel: json['fuel'] == null
          ? const FuelsEntity()
          : const FuelsConverter().fromJson(json['fuel'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$StationColumnFuelModelToJson(StationColumnFuelModel instance) => <String, dynamic>{
      'id': instance.id,
      'multi_card_name': instance.multiCardName,
      'bar_size': instance.barSize,
      'fuel': const FuelsConverter().toJson(instance.fuel),
    };
