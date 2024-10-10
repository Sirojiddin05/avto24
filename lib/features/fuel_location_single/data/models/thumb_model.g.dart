// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'thumb_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ThumbModel _$ThumbModelFromJson(Map<String, dynamic> json) => ThumbModel(
      original: json['original'] as String? ?? '',
      s100x100: json['s100x100'] as String? ?? '',
      s500x500: json['s500x500'] as String? ?? '',
      s1000x1000: json['s1000x1000'] as String? ?? '',
    );

Map<String, dynamic> _$ThumbModelToJson(ThumbModel instance) =>
    <String, dynamic>{
      'original': instance.original,
      's100x100': instance.s100x100,
      's500x500': instance.s500x500,
      's1000x1000': instance.s1000x1000,
    };
