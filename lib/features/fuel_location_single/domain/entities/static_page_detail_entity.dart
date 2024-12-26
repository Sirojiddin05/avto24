import 'package:equatable/equatable.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/static_page_detail_model.dart';
import 'package:json_annotation/json_annotation.dart';

class StaticPageDetailEntity extends Equatable {
  final String id;
  final String title;
  final String type;
  final int source;
  final String content;
  final String createdAt;
  final String updatedAt;

  const StaticPageDetailEntity({
    this.id = '',
    this.title = '',
    this.type = '',
    this.source = -1,
    this.content = '',
    this.createdAt = '',
    this.updatedAt = '',
  });

  @override
  List<Object?> get props => [];
}

class StaticPageDetailConverter implements JsonConverter<StaticPageDetailEntity, Map<String, dynamic>?> {
  const StaticPageDetailConverter();
  @override
  StaticPageDetailEntity fromJson(Map<String, dynamic>? json) => StaticPageDetailModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(StaticPageDetailEntity object) => {};
}
