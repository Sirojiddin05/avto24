import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/media_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/icon_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class MediaEntity extends Equatable {
  final String id;
  @IconEntityConverter()
  final IconEntity media;
  final int status;
  final String createdAt;

  const MediaEntity(
      {this.id = '',
      this.createdAt = '',
      this.media = const IconEntity(),
      this.status = -1});

  @override
  List<Object?> get props => [id, createdAt, media, status];
}

class MediaEntityConverter<S>
    implements JsonConverter<MediaEntity, Map<String, dynamic>?> {
  const MediaEntityConverter();

  @override
  MediaEntity fromJson(Map<String, dynamic>? json) =>
      MediaModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(MediaEntity object) => MediaModel(
          id: object.id,
          createdAt: object.createdAt,
          media: object.media,
          status: object.status)
      .toJson();
}
