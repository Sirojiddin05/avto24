import 'package:i_watt_app/features/profile/domain/entities/country_entity.dart';

class CurrencyEntity {
  final String name;
  final String code;
  final String symbol;
  final CountryEntity country;

  const CurrencyEntity({
    this.name = '',
    this.code = '',
    this.symbol = '',
    this.country = const CountryEntity(),
  });
}
