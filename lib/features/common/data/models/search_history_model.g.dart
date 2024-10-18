// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchHistoryModel _$SearchHistoryModelFromJson(Map<String, dynamic> json) =>
    SearchHistoryModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      chargeStationId: (json['charge_station_id'] as num?)?.toInt() ?? -1,
      fuelStationId: (json['fuel_station_id'] as num?)?.toInt() ?? -1,
      stationName: json['station_name'] as String? ?? '',
      stationType: json['station_type'] as String? ?? '',
    );

Map<String, dynamic> _$SearchHistoryModelToJson(SearchHistoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'station_type': instance.stationType,
      'station_name': instance.stationName,
      'fuel_station_id': instance.fuelStationId,
      'charge_station_id': instance.chargeStationId,
    };
