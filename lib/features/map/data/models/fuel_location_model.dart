import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_list_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fuel_location_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FuelLocationModel extends FuelLocationEntity {
  const FuelLocationModel({
    super.id = -1,
    super.name = '',
    super.legalName = '',
    super.logo = '',
    super.address = '',
    super.isOpenNow = false,
    super.isOpen_24_7 = false,
    super.longitude = '',
    super.latitude = '',
    super.fuels = const [],
  });
  factory FuelLocationModel.fromJson(Map<String, dynamic> json) => _$FuelLocationModelFromJson(json);
}
