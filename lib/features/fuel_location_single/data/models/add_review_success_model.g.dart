// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_review_success_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddReviewSuccessModel _$AddReviewSuccessModelFromJson(
        Map<String, dynamic> json) =>
    AddReviewSuccessModel(
      id: json['id'] as String? ?? '',
      userReviewCount: (json['user_review_count'] as num?)?.toInt() ?? 0,
      company: json['company'] as String? ?? '',
      product: json['product'] as String? ?? '',
      comment: json['comment'] as String? ?? '',
      rating: json['rating'] as num? ?? 0,
      isAnonymous: json['is_anonymous'] as bool? ?? false,
    );

Map<String, dynamic> _$AddReviewSuccessModelToJson(
        AddReviewSuccessModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_review_count': instance.userReviewCount,
      'company': instance.company,
      'product': instance.product,
      'comment': instance.comment,
      'rating': instance.rating,
      'is_anonymous': instance.isAnonymous,
    };
