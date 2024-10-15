// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'static_page_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StaticPageDetailModel _$StaticPageDetailModelFromJson(
        Map<String, dynamic> json) =>
    StaticPageDetailModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      type: json['type'] as String? ?? '',
      source: (json['source'] as num?)?.toInt() ?? -1,
      updatedAt: json['updated_at'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
    );

Map<String, dynamic> _$StaticPageDetailModelToJson(
        StaticPageDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'source': instance.source,
      'content': instance.content,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
