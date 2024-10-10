// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewUserModel _$ReviewUserModelFromJson(Map<String, dynamic> json) =>
    ReviewUserModel(
      id: json['id'] as String? ?? '',
      avatar: json['avatar'] == null
          ? const ImageEntity()
          : const ImageConverter()
              .fromJson(json['avatar'] as Map<String, dynamic>?),
      email: json['email'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      isVerified: json['is_verified'] as bool? ?? false,
      lastName: json['last_name'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      pinfl: json['pinfl'] as String? ?? '',
      ssoId: json['sso_id'] as String? ?? '-',
    );

Map<String, dynamic> _$ReviewUserModelToJson(ReviewUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar': const ImageConverter().toJson(instance.avatar),
      'sso_id': instance.ssoId,
      'pinfl': instance.pinfl,
      'phone_number': instance.phoneNumber,
      'email': instance.email,
      'is_verified': instance.isVerified,
    };
