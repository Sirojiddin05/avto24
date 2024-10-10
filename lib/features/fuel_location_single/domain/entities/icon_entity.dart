import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/icon_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/thumb_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class IconEntity extends Equatable {
  final String original;
  final String s100x100;
  final String s500x500;
  final String s1000x1000;
  @ThumbEntityConverter()
  final ThumbEntity? thumbnail;
  const IconEntity({
    this.original = '',
    this.s100x100 = '',
    this.s500x500 = '',
    this.s1000x1000 = '',
    this.thumbnail,
  });

  bool isNotEmpty() {
    return original.isNotEmpty &&
        s100x100.isNotEmpty &&
        s500x500.isNotEmpty &&
        s1000x1000.isNotEmpty;
  }

  @override
  List<Object?> get props =>
      [original, s100x100, s500x500, s1000x1000, thumbnail];
}

class IconEntityConverter<S>
    implements JsonConverter<IconEntity, Map<String, dynamic>?> {
  const IconEntityConverter();

  @override
  IconEntity fromJson(Map<String, dynamic>? json) =>
      IconModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(IconEntity object) => IconModel(
          original: object.original,
          s100x100: object.s100x100,
          s500x500: object.s500x500,
          s1000x1000: object.s1000x1000,
          thumbnail: object.thumbnail)
      .toJson();
}
