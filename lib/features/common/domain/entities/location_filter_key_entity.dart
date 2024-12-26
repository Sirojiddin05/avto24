import 'package:avto_24_navigator_package/features/common/data/models/location_filter_key_model.dart';
import 'package:json_annotation/json_annotation.dart';

class LocationFilterKeyEntity {
  final int id;
  final String icon;
  final String title;
  final String key;

  const LocationFilterKeyEntity({
    this.id = -1,
    this.icon = '',
    this.title = '',
    this.key = '',
  });
}

class LocationFilterKeyConverter implements JsonConverter<LocationFilterKeyEntity, Map<String, dynamic>> {
  const LocationFilterKeyConverter();

  @override
  LocationFilterKeyEntity fromJson(Map<String, dynamic> json) => LocationFilterKeyModel.fromJson(json);

  @override
  Map<String, dynamic> toJson(LocationFilterKeyEntity object) => {};
}
