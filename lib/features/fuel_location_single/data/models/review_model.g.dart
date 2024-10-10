// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewModel _$ReviewModelFromJson(Map<String, dynamic> json) => ReviewModel(
      id: json['id'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? -1,
      answers: const AnswerConverter()
          .fromJson(json['answers'] as Map<String, dynamic>?),
      comment: json['comment'] as String? ?? '',
      company: json['company'] == null
          ? const ReviewCompanyEntity()
          : const ReviewCompanyEntityConverter()
              .fromJson(json['company'] as Map<String, dynamic>?),
      createdAt: json['created_at'] as String? ?? '',
      isAnonymous: json['is_anonymous'] as bool? ?? false,
      isLiked: json['is_liked'] as bool? ?? false,
      likesCount: (json['likes_count'] as num?)?.toInt() ?? -1,
      media: (json['media'] as List<dynamic>?)
              ?.map((e) => const MediaEntityConverter()
                  .fromJson(e as Map<String, dynamic>?))
              .toList() ??
          const [],
      product: json['product'] == null
          ? const ProductEntity()
          : const ProductEntityConverter()
              .fromJson(json['product'] as Map<String, dynamic>?),
      status: (json['status'] as num?)?.toInt() ?? 0,
      user: json['user'] == null
          ? const ReviewUserEntity()
          : const ReviewUserEntityConverter()
              .fromJson(json['user'] as Map<String, dynamic>?),
      canDelete: json['can_delete'] as bool? ?? false,
      canEdit: json['can_edit'] as bool? ?? false,
      isMyReview: json['is_my_review'] as bool? ?? false,
      shortUrl: json['short_url'] as String? ?? '',
      isExternal: json['is_external'] as bool? ?? false,
      externalUser: json['external_user'] == null
          ? const ReviewExternalUserEntity()
          : const ReviewExternalUserEntityConverter()
              .fromJson(json['external_user'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$ReviewModelToJson(ReviewModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'answers': _$JsonConverterToJson<Map<String, dynamic>?, AnswerEntity>(
          instance.answers, const AnswerConverter().toJson),
      'company': const ReviewCompanyEntityConverter().toJson(instance.company),
      'product': const ProductEntityConverter().toJson(instance.product),
      'is_anonymous': instance.isAnonymous,
      'is_external': instance.isExternal,
      'external_user': const ReviewExternalUserEntityConverter()
          .toJson(instance.externalUser),
      'user': const ReviewUserEntityConverter().toJson(instance.user),
      'comment': instance.comment,
      'rating': instance.rating,
      'likes_count': instance.likesCount,
      'is_liked': instance.isLiked,
      'is_my_review': instance.isMyReview,
      'status': instance.status,
      'created_at': instance.createdAt,
      'can_edit': instance.canEdit,
      'can_delete': instance.canDelete,
      'media': instance.media.map(const MediaEntityConverter().toJson).toList(),
      'short_url': instance.shortUrl,
    };

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
