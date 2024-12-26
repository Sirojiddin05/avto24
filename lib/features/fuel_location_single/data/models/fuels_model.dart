import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fuels_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FuelsModel extends FuelsEntity {
  const FuelsModel({
    super.id,
    super.available,
    super.lastConfirmedAt,
    super.price,
    super.type,
    super.cheapest,
    super.category,
    super.discount,
    super.name,
  });

  factory FuelsModel.fromJson(Map<String, dynamic> json) => _$FuelsModelFromJson(json);
}

class FuelsConverter<S> implements JsonConverter<FuelsEntity, Map<String, dynamic>?> {
  const FuelsConverter();

  @override
  FuelsEntity fromJson(Map<String, dynamic>? json) => FuelsModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(FuelsEntity object) => {};
}
