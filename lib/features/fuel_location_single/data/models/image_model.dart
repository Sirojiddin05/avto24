import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/image_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'image_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ImageModel extends ImageEntity {
  const ImageModel({
    super.original,
    super.s100x100,
    super.s500x500,
    super.s1000x1000,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
        original: json['original'] as String? ?? '',
        s100x100: "${AppConstants.commetaCdnProd}/100x100/${(json['s100x100'] as String? ?? '')}",
        s500x500: "${AppConstants.commetaCdnProd}/s500x500/${(json['s500x500'] as String? ?? '')}",
        s1000x1000: "${AppConstants.commetaCdnProd}/s1000x1000/${(json['s1000x1000'] as String? ?? '')}");
  }

  @override
  Map<String, dynamic> toJson() => _$ImageModelToJson(this);
}
