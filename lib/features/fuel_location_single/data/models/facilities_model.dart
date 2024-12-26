import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/facilities_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'facilities_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FacilitiesModel extends FacilitiesEntity {
  const FacilitiesModel({super.id, super.icon, super.subFacilities, super.title});

  factory FacilitiesModel.fromJson(Map<String, dynamic> json) => _$FacilitiesModelFromJson(json);
}

class FacilitiesConverter<S> implements JsonConverter<FacilitiesEntity, Map<String, dynamic>?> {
  const FacilitiesConverter();

  @override
  FacilitiesEntity fromJson(Map<String, dynamic>? json) => FacilitiesModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(FacilitiesEntity object) => {};
}
