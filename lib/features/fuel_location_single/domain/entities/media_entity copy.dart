import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:avto_24_navigator_package/core/util/enums/media_types_enum.dart';

class MediaEntityLocal extends Equatable {
  final String id;
  final String mediaUrl;
  final MediaType mediaType;
  final Uint8List? uint8list;
  final bool isUrl;
  final bool isDeleted;

  const MediaEntityLocal({
    this.id = '',
    required this.mediaUrl,
    required this.mediaType,
    this.uint8list,
    this.isUrl = false,
    this.isDeleted = false,
  });

  @override
  List<Object?> get props => [
        id,
        mediaUrl,
        mediaType,
        uint8list,
        isUrl,
        isDeleted,
      ];
}
