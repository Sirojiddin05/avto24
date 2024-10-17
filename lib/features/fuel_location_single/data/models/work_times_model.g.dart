// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_times_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkTimesModel _$WorkTimesModelFromJson(Map<String, dynamic> json) =>
    WorkTimesModel(
      day: (json['day'] as num?)?.toInt() ?? -1,
      end: json['end'] as String? ?? '',
      start: json['start'] as String? ?? '',
    );

Map<String, dynamic> _$WorkTimesModelToJson(WorkTimesModel instance) =>
    <String, dynamic>{
      'day': instance.day,
      'start': instance.start,
      'end': instance.end,
    };
