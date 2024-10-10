// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaModel _$MediaModelFromJson(Map<String, dynamic> json) => MediaModel(
      id: json['id'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      media: json['media'] == null
          ? const IconEntity()
          : const IconEntityConverter()
              .fromJson(json['media'] as Map<String, dynamic>?),
      status: (json['status'] as num?)?.toInt() ?? -1,
    );

Map<String, dynamic> _$MediaModelToJson(MediaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'media': const IconEntityConverter().toJson(instance.media),
      'status': instance.status,
      'created_at': instance.createdAt,
    };
