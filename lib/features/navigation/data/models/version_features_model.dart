import 'package:avto_24_navigator_package/features/navigation/domain/entity/version_features_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'version_features_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SliderDataModel extends SliderDataEntity {
  const SliderDataModel({
    super.id,
    super.version,
    super.title,
    super.description,
    super.file,
  });

  factory SliderDataModel.fromJson(Map<String, dynamic> json) => _$SliderDataModelFromJson(json);
}
