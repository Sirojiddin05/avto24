import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'changed_fuel_data_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ChangedFuelDataModel extends ChangedFuelDataEntity {
  const ChangedFuelDataModel({
    super.fuel,
    super.available,
    super.price,
  });

  factory ChangedFuelDataModel.fromJson(Map<String, dynamic> json) => _$ChangedFuelDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangedFuelDataModelToJson(this);
}
