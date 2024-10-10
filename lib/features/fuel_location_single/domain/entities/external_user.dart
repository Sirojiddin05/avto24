import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/review_external_user.dart';
import 'package:json_annotation/json_annotation.dart';

class ReviewExternalUserEntity extends Equatable {
  final String id;
  final String fullName;
  final bool isVerified;

  const ReviewExternalUserEntity({
    this.id = '',
    this.fullName = '',
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [id, fullName, isVerified];
}

class ReviewExternalUserEntityConverter<S>
    implements JsonConverter<ReviewExternalUserEntity, Map<String, dynamic>?> {
  const ReviewExternalUserEntityConverter();

  @override
  ReviewExternalUserEntity fromJson(Map<String, dynamic>? json) =>
      ReviewExternalUserModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(ReviewExternalUserEntity object) =>
      ReviewExternalUserModel(
              id: object.id,
              fullName: object.fullName,
              isVerified: object.isVerified)
          .toJson();
}
