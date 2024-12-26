import 'package:equatable/equatable.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/answer_model.dart';
import 'package:json_annotation/json_annotation.dart';

class AnswerEntity extends Equatable {
  const AnswerEntity({this.id = '', this.comment = '', this.createdAt = ''});

  final String id;
  final String comment;
  final String createdAt;
  bool get isNotEmpty => id.isNotEmpty;
  @override
  List<Object?> get props => [id, comment, createdAt];
}

class AnswerConverter<S> implements JsonConverter<AnswerEntity, Map<String, dynamic>?> {
  const AnswerConverter();

  @override
  AnswerEntity fromJson(Map<String, dynamic>? json) => AnswerModel.fromJson(json ?? {});

  @override
  Map<String, dynamic> toJson(AnswerEntity object) =>
      AnswerModel(id: object.id, comment: object.comment, createdAt: object.createdAt).toJson();
}
