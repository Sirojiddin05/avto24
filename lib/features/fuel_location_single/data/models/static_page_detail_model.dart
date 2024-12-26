import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/static_page_detail_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'static_page_detail_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class StaticPageDetailModel extends StaticPageDetailEntity {
  const StaticPageDetailModel({
    required super.id,
    required super.title,
    required super.content,
    required super.type,
    required super.source,
    required super.updatedAt,
    required super.createdAt,
  });

  factory StaticPageDetailModel.fromJson(Map<String, dynamic> json) => _$StaticPageDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$StaticPageDetailModelToJson(this);
}
