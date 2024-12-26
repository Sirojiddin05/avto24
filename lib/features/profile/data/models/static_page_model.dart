import 'package:avto_24_navigator_package/features/profile/domain/entities/static_page_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'static_page_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class StaticPageModel extends StaticPageEntity {
  const StaticPageModel({super.title, super.content});

  factory StaticPageModel.fromJson(Map<String, dynamic> json) => _$StaticPageModelFromJson(json);
}
