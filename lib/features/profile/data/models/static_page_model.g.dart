// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'static_page_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StaticPageModel _$StaticPageModelFromJson(Map<String, dynamic> json) =>
    StaticPageModel(
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );

Map<String, dynamic> _$StaticPageModelToJson(StaticPageModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
    };
