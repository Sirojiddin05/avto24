import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/review_user_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/image_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class ReviewUserEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  @ImageConverter()
  final ImageEntity avatar;
  final String ssoId;
  final String pinfl;
  final String phoneNumber;
  final String email;
  final bool isVerified;

  const ReviewUserEntity({
    this.id = '',
    this.firstName = '',
    this.lastName = '',
    this.ssoId = '-',
    this.pinfl = '',
    this.phoneNumber = '',
    this.email = '',
    this.avatar = const ImageEntity(),
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        avatar,
        isVerified,
        ssoId,
        pinfl,
        phoneNumber,
        email
      ];
}

class ReviewUserEntityConverter<S>
    implements JsonConverter<ReviewUserEntity, Map<String, dynamic>?> {
  const ReviewUserEntityConverter();

  @override
  ReviewUserEntity fromJson(Map<String, dynamic>? json) =>
      ReviewUserModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(ReviewUserEntity object) => ReviewUserModel(
        id: object.id,
        firstName: object.firstName,
        lastName: object.lastName,
        avatar: object.avatar,
        ssoId: object.ssoId,
        pinfl: object.pinfl,
        phoneNumber: object.phoneNumber,
        email: object.email,
        isVerified: object.isVerified,
      ).toJson();
}
