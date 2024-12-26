import 'package:avto_24_navigator_package/features/profile/data/models/country_model.dart';
import 'package:json_annotation/json_annotation.dart';

class CountryEntity {
  final String icoCode;
  final String name;
  final String icon;

  const CountryEntity({
    this.icoCode = '',
    this.name = '',
    this.icon = '',
  });
}

class CountryConverter implements JsonConverter<CountryEntity, Map<String, dynamic>> {
  const CountryConverter();

  @override
  CountryEntity fromJson(Map<String, dynamic> json) => CountryModel.fromJson(json);

  @override
  Map<String, dynamic> toJson(CountryEntity object) => {};
}
