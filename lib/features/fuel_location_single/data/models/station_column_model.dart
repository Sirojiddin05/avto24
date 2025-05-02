import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/station_column_fuel_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'station_column_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class StationColumnModel extends StationColumnEntity {
  const StationColumnModel({
    super.id,
    super.name,
    super.multiCardColumnId,
    super.fuels,
  });

  factory StationColumnModel.fromJson(Map<String, dynamic> json) => _$StationColumnModelFromJson(json);
}
