import 'package:i_watt_app/features/map/data/models/fuel_model.dart';
import 'package:json_annotation/json_annotation.dart';

class FuelEntity {
  final String typeFuel;
  final String price;
  final String typePrice;

  const FuelEntity({
    this.typeFuel = '',
    this.price = '',
    this.typePrice = '',
  });
}

class FuelConverter<S> implements JsonConverter<FuelEntity, Map<String, dynamic>?> {
  const FuelConverter();

  @override
  FuelModel fromJson(Map<String, dynamic>? json) => FuelModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(FuelEntity object) => this.toJson(object);
}
