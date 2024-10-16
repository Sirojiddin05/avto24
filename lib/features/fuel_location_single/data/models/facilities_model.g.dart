// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facilities_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FacilitiesModel _$FacilitiesModelFromJson(Map<String, dynamic> json) =>
    FacilitiesModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      icon: json['icon'] as String? ?? '',
      subFacilities: (json['sub_facilities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      title: json['title'] as String? ?? '',
    );

Map<String, dynamic> _$FacilitiesModelToJson(FacilitiesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'icon': instance.icon,
      'sub_facilities': instance.subFacilities,
    };
