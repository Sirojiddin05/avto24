// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_company_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewCompanyModel _$ReviewCompanyModelFromJson(Map<String, dynamic> json) =>
    ReviewCompanyModel(
      id: json['id'] as String? ?? '',
      brandLogo: json['brand_logo'] == null
          ? const ImageEntity()
          : const ImageConverter()
              .fromJson(json['brand_logo'] as Map<String, dynamic>?),
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      type: (json['type'] as num?)?.toInt() ?? -1,
      verified: json['verified'] as bool? ?? false,
      isPrivate: json['is_private'] as bool? ?? false,
    );

Map<String, dynamic> _$ReviewCompanyModelToJson(ReviewCompanyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'brand_logo': const ImageConverter().toJson(instance.brandLogo),
      'verified': instance.verified,
      'is_private': instance.isPrivate,
      'type': instance.type,
    };
