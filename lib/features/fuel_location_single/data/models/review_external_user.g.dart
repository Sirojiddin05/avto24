// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_external_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewExternalUserModel _$ReviewExternalUserModelFromJson(
        Map<String, dynamic> json) =>
    ReviewExternalUserModel(
      id: json['id'] as String? ?? '',
      fullName: json['full_name'] as String? ?? '',
      isVerified: json['is_verified'] as bool? ?? false,
    );

Map<String, dynamic> _$ReviewExternalUserModelToJson(
        ReviewExternalUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'is_verified': instance.isVerified,
    };
