import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/facilities_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/fuels_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/work_times_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/your_reports_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'map_station_detail_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MapStationDetailModel extends FuelLocationSingleEntity {
  const MapStationDetailModel({
    super.id,
    super.address,
    super.commonStationId,
    super.distance,
    super.email,
    super.instagram,
    super.isFavorite,
    super.isOpenNow,
    super.isOpen_24_7,
    super.latitude,
    super.spotsCount,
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
    super.youtube,
    super.lastOpenAt,
    super.lastOpenInfoSource,
    super.openStatusVotes,
    super.closedStatusVotes,
    super.totalOpenStatusVotesCount,
    super.nextOpenStatusVoteAt,
    super.yourReports,
    super.warningAboutZapravkaInfo,
    super.buyAvailable,
  });

  factory MapStationDetailModel.fromJson(Map<String, dynamic> json) => _$MapStationDetailModelFromJson(json);
}

class MapStationDetailConverter<S> implements JsonConverter<FuelLocationSingleEntity, Map<String, dynamic>?> {
  const MapStationDetailConverter();

  @override
  FuelLocationSingleEntity fromJson(Map<String, dynamic>? json) => MapStationDetailModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(FuelLocationSingleEntity object) => {};
}
