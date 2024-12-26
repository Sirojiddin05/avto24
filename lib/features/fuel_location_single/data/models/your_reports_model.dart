import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/your_reports_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'your_reports_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class YourReportsModel extends YourReportsEntity {
  const YourReportsModel({
    super.fuel,
    super.available,
    super.createdAt,
    super.nextReportAt,
    super.price,
  });

  factory YourReportsModel.fromJson(Map<String, dynamic> json) => _$YourReportsModelFromJson(json);
}

class YourReportsConverter<S> implements JsonConverter<YourReportsEntity, Map<String, dynamic>?> {
  const YourReportsConverter();

  @override
  YourReportsEntity fromJson(Map<String, dynamic>? json) => YourReportsModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(YourReportsEntity object) => {};
}
