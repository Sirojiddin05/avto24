import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/thumb_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'thumb_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ThumbModel extends ThumbEntity {
  const ThumbModel(
      {super.original, super.s100x100, super.s500x500, super.s1000x1000});

  factory ThumbModel.fromJson(Map<String, dynamic> json) {
    return ThumbModel(
        original: json['original'] as String? ?? '',
        s100x100:
            "${AppConstants.CDN_PROD}/100x100/${(json['s100x100'] as String? ?? '')}",
        s500x500:
            "${AppConstants.CDN_PROD}/s500x500/${(json['s500x500'] as String? ?? '')}",
        s1000x1000:
            "${AppConstants.CDN_PROD}/s1000x1000/${(json['s1000x1000'] as String? ?? '')}");
  }

  Map<String, dynamic> toJson() => _$ThumbModelToJson(this);
}
