import 'package:avto_24_navigator_package/features/common/domain/entities/connector_status_message.dart';
import 'package:json_annotation/json_annotation.dart';

part 'connector_status_message_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ConnectorStatusMessageModel extends ConnectorStatusMessageEntity {
  const ConnectorStatusMessageModel({
    super.connectorId,
    super.status,
  });

  factory ConnectorStatusMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ConnectorStatusMessageModelFromJson(json);
}
