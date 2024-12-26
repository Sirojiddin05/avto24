import 'package:equatable/equatable.dart';
import 'package:avto_24_navigator_package/features/common/data/models/help_model.dart';
import 'package:json_annotation/json_annotation.dart';

// help_add_station_telegram_link
class HelpEntity extends Equatable {
  final String helpTelegramLink;
  final String helpEmail;
  final String helpPhoneNumber;
  final String helpAddStationTelegramLink;

  const HelpEntity({
    this.helpEmail = '',
    this.helpPhoneNumber = '',
    this.helpTelegramLink = '',
    this.helpAddStationTelegramLink = '',
  });

  @override
  List<Object?> get props => [
        helpPhoneNumber,
        helpEmail,
        helpTelegramLink,
        helpAddStationTelegramLink,
      ];
}

class HelpConverter<S> implements JsonConverter<HelpEntity, Map<String, dynamic>?> {
  const HelpConverter();

  @override
  HelpModel fromJson(Map<String, dynamic>? json) => HelpModel.fromJson(json ?? {});

  @override
  Map<String, dynamic> toJson(HelpEntity object) => HelpModel(
        helpPhoneNumber: object.helpPhoneNumber,
        helpEmail: object.helpEmail,
        helpTelegramLink: object.helpTelegramLink,
        helpAddStationTelegramLink: object.helpAddStationTelegramLink,
      ).toJson();
}
