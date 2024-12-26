import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';

class MapLocationEntity {
  final LocationType type;
  final int id;
  final ChargeLocationEntity chargeLocation;
  final FuelLocationEntity fuelLocation;

  const MapLocationEntity({
    this.type = LocationType.none,
    this.id = -1,
    this.chargeLocation = const ChargeLocationEntity(),
    this.fuelLocation = const FuelLocationEntity(),
  });

  bool isChargeLocation() => type.isChargeLocation;

  String get locationAppearance =>
      type.isChargeLocation ? chargeLocation.locationAppearance : fuelLocation.locationAppearance;

  MapLocationEntity copyWith({
    ChargeLocationEntity? chargeLocation,
    FuelLocationEntity? fuelLocation,
  }) {
    return MapLocationEntity(
      id: id,
      type: type,
      chargeLocation: chargeLocation ?? this.chargeLocation,
      fuelLocation: fuelLocation ?? this.fuelLocation,
    );
  }
}

enum LocationType {
  CHARGE,
  FUEL,
  none;

  bool get isChargeLocation => this == LocationType.CHARGE;

  bool get isFuelLocation => this == LocationType.FUEL;
}
