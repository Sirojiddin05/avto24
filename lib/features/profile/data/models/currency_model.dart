import 'package:avto_24_navigator_package/features/profile/domain/entities/country_entity.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/currency_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'currency_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class CurrencyModel extends CurrencyEntity {
  const CurrencyModel({
    super.code,
    super.country,
    super.name,
    super.symbol,
  });
  factory CurrencyModel.fromJson(Map<String, dynamic> json) => _$CurrencyModelFromJson(json);
  Map<String, dynamic> toJson() => _$CurrencyModelToJson(this);
}
