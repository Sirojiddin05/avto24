import 'package:equatable/equatable.dart';
import 'package:avto_24_navigator_package/features/common/data/models/search_history_model.dart';
import 'package:json_annotation/json_annotation.dart';

class SearchHistoryEntity extends Equatable {
  final int id;
  final String stationType;
  final String stationName;
  final int fuelStationId;
  final int chargeStationId;

  const SearchHistoryEntity({
    this.id = -1,
    this.chargeStationId = -1,
    this.fuelStationId = -1,
    this.stationName = '',
    this.stationType = '',
  });

  @override
  List<Object?> get props => [
        id,
        chargeStationId,
        fuelStationId,
        stationName,
        stationType,
      ];
}

class SearchHistoryConverter<S> implements JsonConverter<SearchHistoryEntity, Map<String, dynamic>?> {
  const SearchHistoryConverter();

  @override
  SearchHistoryModel fromJson(Map<String, dynamic>? json) => SearchHistoryModel.fromJson(json ?? {});

  @override
  Map<String, dynamic> toJson(SearchHistoryEntity object) => SearchHistoryModel(
        id: object.id,
        chargeStationId: object.chargeStationId,
        fuelStationId: object.fuelStationId,
        stationName: object.stationName,
        stationType: object.stationType,
      ).toJson();
}
