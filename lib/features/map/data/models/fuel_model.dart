import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fuel_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FuelModel extends FuelEntity {
  const FuelModel({
    super.price,
    super.cheapest,
    super.discount,
  });
  factory FuelModel.fromJson(Map<String, dynamic> json) => _$FuelModelFromJson(json);
}
