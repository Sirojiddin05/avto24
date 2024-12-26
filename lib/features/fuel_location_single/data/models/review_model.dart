import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/external_user.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/product_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_company_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'review_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: false)
class ReviewModel extends ReviewEntity {
  const ReviewModel(
      {super.id,
      super.rating,
      super.answers,
      super.comment,
      super.company,
      super.createdAt,
      super.isAnonymous,
      super.isLiked,
      super.likesCount,
      super.media,
      super.product,
      super.status,
      super.user,
      super.canDelete,
      super.canEdit,
      super.isMyReview,
      super.shortUrl,
      super.isExternal,
      super.externalUser});

  factory ReviewModel.fromJson(Map<String, dynamic> json) => _$ReviewModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);
}
