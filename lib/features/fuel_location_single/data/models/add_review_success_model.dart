import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/add_review_success_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'add_review_success_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: false)
class AddReviewSuccessModel extends AddReviewSuccessEntity {
  AddReviewSuccessModel({
    required super.id,
    required super.userReviewCount,
    required super.company,
    required super.product,
    required super.comment,
    required super.rating,
    required super.isAnonymous,
  });

  ///{"id":"9b3ff43d-94b0-4f2f-8d3c-7bfce2e1e285","company":"26aa1d68-9097-4bf6-858b-96cead20c648","product":null,"comment":"Matn.uz proyekti judayam foydali chiqqan.","rating":5,"is_anonymous":false,"user_review_count":1}

  factory AddReviewSuccessModel.fromJson(Map<String, dynamic> json) => _$AddReviewSuccessModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddReviewSuccessModelToJson(this);
}
