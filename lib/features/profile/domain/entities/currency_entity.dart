import 'package:i_watt_app/features/profile/data/models/currency_model.dart';
import 'package:i_watt_app/features/profile/domain/entities/country_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class CurrencyEntity {
  final String name;
  final String code;
  final String symbol;
  @CountryConverter()
  final CountryEntity country;

  const CurrencyEntity({
    this.name = '',
    this.code = '',
    this.symbol = '',
    this.country = const CountryEntity(),
  });
}

class CurrencyConverter implements JsonConverter<CurrencyEntity, Map<String, dynamic>> {
  const CurrencyConverter();

  @override
  CurrencyEntity fromJson(Map<String, dynamic> json) => CurrencyModel.fromJson(json);

  @override
  Map<String, dynamic> toJson(CurrencyEntity object) => {};
}
