import 'package:avto_24_navigator_package/features/profile/domain/entities/currency_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserModel extends UserEntity {
  const UserModel({
    super.id,
    super.firstName,
    super.lastName,
    super.middleName,
    super.phone,
    super.photo,
    super.dateOfBirth,
    super.language,
    super.notificationCount,
    super.isNotificationEnabled,
    super.balance,
    super.gender,
    super.currency,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
