import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/fuels_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_fuel_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'station_column_fuel_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class StationColumnFuelModel extends StationColumnFuelEntity {
  const StationColumnFuelModel({
    super.id,
    super.multiCardName,
    super.barSize,
    super.fuel,
  });

  factory StationColumnFuelModel.fromJson(Map<String, dynamic> json) => _$StationColumnFuelModelFromJson(json);
}

class StationColumnFuelConverter<S> implements JsonConverter<StationColumnFuelEntity, Map<String, dynamic>?> {
  const StationColumnFuelConverter();

  @override
  StationColumnFuelEntity fromJson(Map<String, dynamic>? json) => StationColumnFuelModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(StationColumnFuelEntity object) => {};
}
