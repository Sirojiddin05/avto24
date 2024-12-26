import 'package:avto_24_navigator_package/features/profile/data/models/currency_model.dart';
import 'package:avto_24_navigator_package/features/profile/domain/entities/country_entity.dart';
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

  CurrencyEntity copyWith({
    String? name,
    String? code,
    String? symbol,
    CountryEntity? country,
  }) {
    return CurrencyEntity(
      name: name ?? this.name,
      code: code ?? this.code,
      symbol: symbol ?? this.symbol,
      country: country ?? this.country,
    );
  }
}

class CurrencyConverter implements JsonConverter<CurrencyEntity, Map<String, dynamic>> {
  const CurrencyConverter();

  @override
  CurrencyEntity fromJson(Map<String, dynamic> json) => CurrencyModel.fromJson(json);

  @override
  Map<String, dynamic> toJson(CurrencyEntity object) => {};
}
