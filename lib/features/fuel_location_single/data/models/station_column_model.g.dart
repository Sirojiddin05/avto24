// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'station_column_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StationColumnModel _$StationColumnModelFromJson(Map<String, dynamic> json) =>
    StationColumnModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      name: json['name'] as String? ?? '',
      multiCardColumnId: json['multi_card_column_id'] as String? ?? '',
      fuels: (json['fuels'] as List<dynamic>?)
              ?.map((e) => const StationColumnFuelConverter()
                  .fromJson(e as Map<String, dynamic>?))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$StationColumnModelToJson(StationColumnModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'multi_card_column_id': instance.multiCardColumnId,
      'fuels': instance.fuels
          .map(const StationColumnFuelConverter().toJson)
          .toList(),
    };
