import 'package:i_watt_app/features/fuel_location_single/data/models/facilities_model.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/fuels_model.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/work_times_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'map_station_detail_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MapStationDetailModel extends MapStationDetailEntity {
  const MapStationDetailModel(
      {super.id,
      super.address,
      super.commonStationId,
      super.distance,
      super.email,
      super.instagram,
      super.isFavorite,
      super.isOpenNow,
      super.isOpen_24_7,
      super.latitude,
      super.legalName,
      super.logo,
      super.longitude,
      super.name,
      super.phone,
      super.sharhId,
      super.telegram,
      super.website,
      super.fuels,
      super.galleries,
      super.workTimes,
      super.facilities,
      super.rating,
      super.reviewCount,
      super.workType,
      super.youtube});

  factory MapStationDetailModel.fromJson(Map<String, dynamic> json) =>
      _$MapStationDetailModelFromJson(json);
}

class MapStationDetailConverter<S>
    implements JsonConverter<MapStationDetailEntity, Map<String, dynamic>?> {
  const MapStationDetailConverter();

  @override
  MapStationDetailEntity fromJson(Map<String, dynamic>? json) =>
      MapStationDetailModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(MapStationDetailEntity object) => {};
}
