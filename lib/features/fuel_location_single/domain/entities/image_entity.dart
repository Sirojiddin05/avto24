import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/image_model.dart';
import 'package:json_annotation/json_annotation.dart';

class ImageEntity extends Equatable {
  final String original;
  final String s100x100;
  final String s500x500;
  final String s1000x1000;

  const ImageEntity({
    this.original = '',
    this.s100x100 = '',
    this.s500x500 = '',
    this.s1000x1000 = '',
  });

  bool isNotEmpty() =>
      original.isNotEmpty &&
      s100x100.isNotEmpty &&
      s500x500.isNotEmpty &&
      s1000x1000.isNotEmpty;

  @override
  Map<String, dynamic>? toJson() => {
        "original": original,
        "s100x100": s100x100,
        "s500x500": s500x500,
        "s1000x1000": s1000x1000,
      };

  @override
  List<Object?> get props => [
        original,
        s100x100,
        s500x500,
        s1000x1000,
      ];
}

class ImageConverter
    implements JsonConverter<ImageEntity, Map<String, dynamic>?> {
  const ImageConverter();

  @override
  ImageEntity fromJson(Map<String, dynamic>? json) {
    return ImageModel.fromJson(json ?? {});
  }

  @override
  Map<String, dynamic>? toJson(ImageEntity object) => {
        "original": object.original,
        "s100x100": object.s100x100,
        "s500x500": object.s500x500,
        "s1000x1000": object.s1000x1000,
      };
}
