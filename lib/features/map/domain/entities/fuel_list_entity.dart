import 'package:avto_24_navigator_package/features/map/data/models/fuel_list_model.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class FuelListEntity {
  @FuelConverter()
  final FuelEntity petrol;
  @FuelConverter()
  final FuelEntity methane;
  @FuelConverter()
  final FuelEntity propane;
  @FuelConverter()
  final FuelEntity diesel;

  const FuelListEntity({
    this.petrol = const FuelEntity(),
    this.methane = const FuelEntity(),
    this.propane = const FuelEntity(),
    this.diesel = const FuelEntity(),
  });
}

class FuelListConverter<S> implements JsonConverter<FuelListEntity, Map<String, dynamic>?> {
  const FuelListConverter();

  @override
  FuelListModel fromJson(Map<String, dynamic>? json) => FuelListModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(FuelListEntity object) => this.toJson(object);
}
