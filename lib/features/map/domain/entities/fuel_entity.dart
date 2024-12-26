import 'package:avto_24_navigator_package/features/map/data/models/fuel_model.dart';
import 'package:json_annotation/json_annotation.dart';

class FuelEntity {
  final num price;
  final bool cheapest;
  final bool discount;
  const FuelEntity({
    this.price = -1,
    this.cheapest = false,
    this.discount = false,
  });
}

class FuelConverter<S> implements JsonConverter<FuelEntity, Map<String, dynamic>?> {
  const FuelConverter();

  @override
  FuelModel fromJson(Map<String, dynamic>? json) => FuelModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(FuelEntity object) => this.toJson(object);
}
