import 'package:equatable/equatable.dart';

class UploadFileEntity extends Equatable {
  final String? id;
  final String? file;
  final String? type;
  final String? fileName;
  final int? fileType;

  const UploadFileEntity({
    this.id = '',
    this.file = '',
    this.type = '',
    this.fileName = '',
    this.fileType = -1,
  });

  @override
  List<Object?> get props => [
        id,
        file,
        type,
        fileName,
        fileType,
      ];
}
