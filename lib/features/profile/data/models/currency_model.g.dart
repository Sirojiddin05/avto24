// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrencyModel _$CurrencyModelFromJson(Map<String, dynamic> json) =>
    CurrencyModel(
      code: json['code'] as String? ?? '',
      country: json['country'] == null
          ? const CountryEntity()
          : const CountryConverter()
              .fromJson(json['country'] as Map<String, dynamic>),
      name: json['name'] as String? ?? '',
      symbol: json['symbol'] as String? ?? '',
    );

Map<String, dynamic> _$CurrencyModelToJson(CurrencyModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'code': instance.code,
      'symbol': instance.symbol,
      'country': const CountryConverter().toJson(instance.country),
    };
