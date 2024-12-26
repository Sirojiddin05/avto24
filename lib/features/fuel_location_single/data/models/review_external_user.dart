import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/external_user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'review_external_user.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReviewExternalUserModel extends ReviewExternalUserEntity {
  const ReviewExternalUserModel({super.id, super.fullName, super.isVerified});

  factory ReviewExternalUserModel.fromJson(Map<String, dynamic> json) => _$ReviewExternalUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewExternalUserModelToJson(this);
}
