import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_list_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'fuel_list_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FuelListModel extends FuelListEntity {
  const FuelListModel({
    super.petrol,
    super.methane,
    super.diesel,
    super.propane,
  });
  factory FuelListModel.fromJson(Map<String, dynamic> json) => _$FuelListModelFromJson(json);
}
