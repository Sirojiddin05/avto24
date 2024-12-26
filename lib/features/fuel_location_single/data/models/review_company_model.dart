import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/image_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_company_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'review_company_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReviewCompanyModel extends ReviewCompanyEntity {
  const ReviewCompanyModel(
      {super.id,
      super.brandLogo,
      super.name,
      super.slug,
      super.type,
      super.verified,
      super.isPrivate});

  factory ReviewCompanyModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewCompanyModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewCompanyModelToJson(this);
}
