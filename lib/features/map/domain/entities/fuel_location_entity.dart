import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';

class FuelLocationEntity {
  final int id;
  final String name;
  final String legalName;
  final String logo;
  final String address;
  final bool isOpenNow;
  final bool isOpen_24_7;
  final String longitude;
  final String latitude;
  @FuelConverter()
  final List<FuelEntity> fuels;

  const FuelLocationEntity({
    this.id = -1,
    this.name = '',
    this.legalName = '',
    this.logo = '',
    this.address = '',
    this.isOpenNow = false,
    this.isOpen_24_7 = false,
    this.longitude = '',
    this.latitude = '',
    this.fuels = const [],
  });
}
