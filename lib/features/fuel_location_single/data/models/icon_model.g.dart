// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'icon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IconModel _$IconModelFromJson(Map<String, dynamic> json) => IconModel(
      original: json['original'] as String? ?? '',
      s100x100: json['s100x100'] as String? ?? '',
      s500x500: json['s500x500'] as String? ?? '',
      s1000x1000: json['s1000x1000'] as String? ?? '',
      thumbnail: const ThumbEntityConverter()
          .fromJson(json['thumbnail'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$IconModelToJson(IconModel instance) => <String, dynamic>{
      'original': instance.original,
      's100x100': instance.s100x100,
      's500x500': instance.s500x500,
      's1000x1000': instance.s1000x1000,
      'thumbnail': _$JsonConverterToJson<Map<String, dynamic>?, ThumbEntity>(
          instance.thumbnail, const ThumbEntityConverter().toJson),
    };

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
