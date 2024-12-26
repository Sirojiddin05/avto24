import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/thumb_model.dart';
import 'package:json_annotation/json_annotation.dart';

class ThumbEntity {
  final String original;
  final String s100x100;
  final String s500x500;
  final String s1000x1000;

  const ThumbEntity({
    this.original = '',
    this.s100x100 = '',
    this.s500x500 = '',
    this.s1000x1000 = '',
  });
}

class ThumbEntityConverter implements JsonConverter<ThumbEntity, Map<String, dynamic>?> {
  const ThumbEntityConverter();
  @override
  ThumbEntity fromJson(Map<String, dynamic>? json) => ThumbModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(ThumbEntity object) => {};
}
