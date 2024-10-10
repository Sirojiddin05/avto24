import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/review_company_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/image_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class ReviewCompanyEntity extends Equatable {
  final String id;
  final String name;
  final String slug;
  @ImageConverter()
  final ImageEntity brandLogo;
  final bool verified;
  final bool isPrivate;
  final int type;

  const ReviewCompanyEntity(
      {this.id = '',
      this.name = '',
      this.slug = '',
      this.brandLogo = const ImageEntity(),
      this.verified = false,
      this.isPrivate = false,
      this.type = -1});

  @override
  List<Object?> get props =>
      [id, name, slug, brandLogo, verified, isPrivate, type];
}

class ReviewCompanyEntityConverter<S>
    implements JsonConverter<ReviewCompanyEntity, Map<String, dynamic>?> {
  const ReviewCompanyEntityConverter();

  @override
  ReviewCompanyEntity fromJson(Map<String, dynamic>? json) =>
      ReviewCompanyModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(ReviewCompanyEntity object) =>
      ReviewCompanyModel(
              id: object.id,
              name: object.name,
              slug: object.slug,
              brandLogo: object.brandLogo,
              verified: object.verified)
          .toJson();
}
