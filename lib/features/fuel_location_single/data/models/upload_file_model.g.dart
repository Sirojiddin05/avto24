// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadFileModel _$UploadFileModelFromJson(Map<String, dynamic> json) =>
    UploadFileModel(
      id: json['id'] as String? ?? '',
      file: json['file'] as String? ?? '',
      type: json['type'] as String? ?? '',
      fileName: json['file_name'] as String? ?? '',
      fileType: (json['file_type'] as num?)?.toInt() ?? -1,
    );

Map<String, dynamic> _$UploadFileModelToJson(UploadFileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'file': instance.file,
      'type': instance.type,
      'file_name': instance.fileName,
      'file_type': instance.fileType,
    };
