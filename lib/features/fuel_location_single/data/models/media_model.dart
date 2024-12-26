import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/icon_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/media_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'media_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MediaModel extends MediaEntity {
  const MediaModel({super.id, super.createdAt, super.media, super.status});

  factory MediaModel.fromJson(Map<String, dynamic> json) => _$MediaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MediaModelToJson(this);
}
