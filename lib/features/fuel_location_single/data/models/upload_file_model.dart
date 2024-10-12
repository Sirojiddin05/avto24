import 'package:i_watt_app/features/fuel_location_single/domain/entities/upload_file_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'upload_file_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UploadFileModel extends UploadFileEntity {
  const UploadFileModel({
    required super.id,
    required super.file,
    required super.type,
    required super.fileName,
    required super.fileType,
  });

  factory UploadFileModel.fromJson(Map<String, dynamic> json) =>
      _$UploadFileModelFromJson(json);
}

class UploadFileConverter
    implements JsonConverter<UploadFileModel, Map<String, dynamic>?> {
  const UploadFileConverter();

  @override
  UploadFileModel fromJson(Map<String, dynamic>? json) =>
      UploadFileModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(UploadFileModel object) => {};
}
