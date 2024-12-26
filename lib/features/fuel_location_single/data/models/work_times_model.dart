import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/work_times_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'work_times_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class WorkTimesModel extends WorkTimesEntity {
  const WorkTimesModel({required super.day, required super.end, required super.start, e});

  factory WorkTimesModel.fromJson(Map<String, dynamic> json) => _$WorkTimesModelFromJson(json);
}

class WorkTimesConverter<S> implements JsonConverter<WorkTimesEntity, Map<String, dynamic>?> {
  const WorkTimesConverter();

  @override
  WorkTimesEntity fromJson(Map<String, dynamic>? json) => WorkTimesModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(WorkTimesEntity object) => {};
}
