import 'package:avto_24_navigator_package/features/profile/domain/entities/country_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'country_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class CountryModel extends CountryEntity {
  const CountryModel({
    super.name,
    super.icoCode,
    super.icon,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => _$CountryModelFromJson(json);
  Map<String, dynamic> toJson() => _$CountryModelToJson(this);
}
