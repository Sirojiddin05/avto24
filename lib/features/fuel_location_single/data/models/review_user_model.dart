import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/image_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'review_user_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReviewUserModel extends ReviewUserEntity {
  const ReviewUserModel(
      {super.id,
      super.avatar,
      super.email,
      super.firstName,
      super.isVerified,
      super.lastName,
      super.phoneNumber,
      super.pinfl,
      super.ssoId});

  factory ReviewUserModel.fromJson(Map<String, dynamic> json) => _$ReviewUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewUserModelToJson(this);
}
