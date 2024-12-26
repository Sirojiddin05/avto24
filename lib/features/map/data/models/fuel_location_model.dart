import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_list_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fuel_location_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FuelLocationModel extends FuelLocationEntity {
  const FuelLocationModel({
    super.id,
    super.name,
    super.legalName,
    super.logo,
    super.locationAppearance,
    super.address,
    super.isOpenNow,
    super.isOpen_24_7,
    super.longitude,
    super.latitude,
    super.fuels,
  });
  factory FuelLocationModel.fromJson(Map<String, dynamic> json) => _$FuelLocationModelFromJson(json);
}
