import 'package:equatable/equatable.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/review_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/external_user.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/product_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_company_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class ReviewEntity extends Equatable {
  final String id;
  @AnswerConverter()
  final AnswerEntity? answers;
  @ReviewCompanyEntityConverter()
  final ReviewCompanyEntity company;
  @ProductEntityConverter()
  final ProductEntity product;
  final String parent;
  final bool isAnonymous;
  final bool isExternal;
  @ReviewExternalUserEntityConverter()
  final ReviewExternalUserEntity externalUser;
  @ReviewUserEntityConverter()
  final ReviewUserEntity user;
  final String comment;
  final double rating;
  final int likesCount;

  final bool isLiked;
  final bool isMyReview;
  final int status;
  final String createdAt;
  final bool canEdit;
  final bool canDelete;
  @MediaEntityConverter()
  final List<MediaEntity> media;
  final String shortUrl;

  const ReviewEntity(
      {this.id = '',
      this.answers,
      this.company = const ReviewCompanyEntity(),
      this.product = const ProductEntity(),
      this.parent = '',
      this.isAnonymous = false,
      this.user = const ReviewUserEntity(),
      this.externalUser = const ReviewExternalUserEntity(),
      this.comment = '',
      this.rating = -1,
      this.likesCount = -1,
      this.isLiked = false,
      this.isMyReview = false,
      this.status = 0,
      this.canEdit = false,
      this.canDelete = false,
      this.createdAt = '',
      this.media = const [],
      this.shortUrl = '',
      this.isExternal = false});

  @override
  List<Object?> get props => [
        id,
        answers,
        company,
        product,
        parent,
        isAnonymous,
        user,
        comment,
        rating,
        likesCount,
        isLiked,
        status,
        createdAt,
        media,
        isMyReview,
        canEdit,
        canDelete,
        shortUrl,
        isExternal,
        externalUser,
      ];

  ReviewEntity copyWith(
      {String? id,
      AnswerEntity? answers,
      ReviewCompanyEntity? company,
      ProductEntity? product,
      bool? isAnonymous,
      ReviewUserEntity? user,
      ReviewExternalUserEntity? externalUser,
      String? comment,
      double? rating,
      int? likesCount,
      bool? isLiked,
      bool? isMyReview,
      int? status,
      String? createdAt,
      bool? canEdit,
      bool? canDelete,
      List<MediaEntity>? media,
      String? shortUrl,
      bool? isExternal}) {
    return ReviewEntity(
      id: id ?? this.id,
      answers: answers ?? this.answers,
      company: company ?? this.company,
      product: product ?? this.product,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      user: user ?? this.user,
      comment: comment ?? this.comment,
      rating: rating ?? this.rating,
      likesCount: likesCount ?? this.likesCount,
      isLiked: isLiked ?? this.isLiked,
      isMyReview: isMyReview ?? this.isMyReview,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      canEdit: canEdit ?? this.canEdit,
      canDelete: canDelete ?? this.canDelete,
      media: media ?? this.media,
      shortUrl: shortUrl ?? this.shortUrl,
      isExternal: isExternal ?? this.isExternal,
      externalUser: externalUser ?? this.externalUser,
    );
  }
}

class ReviewEntityConverter<S> implements JsonConverter<ReviewEntity, Map<String, dynamic>?> {
  const ReviewEntityConverter();

  @override
  ReviewEntity fromJson(Map<String, dynamic>? json) => ReviewModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(ReviewEntity object) => ReviewModel(
          id: object.id,
          answers: object.answers,
          company: object.company,
          product: object.product,
          isAnonymous: object.isAnonymous,
          user: object.user,
          comment: object.comment,
          rating: object.rating,
          likesCount: object.likesCount,
          isLiked: object.isLiked,
          status: object.status,
          createdAt: object.createdAt,
          media: object.media,
          isMyReview: object.isMyReview,
          shortUrl: object.shortUrl,
          isExternal: object.isExternal,
          externalUser: object.externalUser)
      .toJson();
}
