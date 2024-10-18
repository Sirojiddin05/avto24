import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_location_entity.dart';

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
  String get locationAppearance => type.isChargeLocation ? chargeLocation.locationAppearance : fuelLocation.locationAppearance;
}

enum LocationType {
  charge,
  fuel,
  none;

  bool get isChargeLocation => this == LocationType.charge;
  bool get isFuelLocation => this == LocationType.fuel;
}
