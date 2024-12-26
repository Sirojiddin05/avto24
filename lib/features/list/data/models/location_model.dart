import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/vendor_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'location_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class LocationModel extends LocationEntity {
  const LocationModel({
    super.longitude,
    super.latitude,
    super.id,
    super.address,
    super.connectorsCount,
    super.connectorsStatus,
    super.distance,
    super.locationName,
    super.isFavorite,
    super.chargersCount,
    super.logo,
    super.maxElectricPowers,
    super.vendor,
    super.commonStationId,
    super.fuels,
    super.isOpen_24_7,
    super.isOpenNow,
    super.legalName,
    super.name,
    super.spotsCount,
    super.type,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) => _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}
