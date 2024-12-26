import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/answer_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'answer_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AnswerModel extends AnswerEntity {
  const AnswerModel({super.id, super.comment, super.createdAt});

  factory AnswerModel.fromJson(Map<String, dynamic> json) => _$AnswerModelFromJson(json);

  Map<String, dynamic> toJson() => _$AnswerModelToJson(this);
}
