import 'package:avto_24_navigator_package/features/common/domain/entities/search_history_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'search_history_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SearchHistoryModel extends SearchHistoryEntity {
  const SearchHistoryModel({
    super.id,
    super.chargeStationId,
    super.fuelStationId,
    super.stationName,
    super.stationType,
  });

  factory SearchHistoryModel.fromJson(Map<String, dynamic> json) => _$SearchHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$SearchHistoryModelToJson(this);
}
