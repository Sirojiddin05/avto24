import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/fuels_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:equatable/equatable.dart';

class StationColumnFuelEntity extends Equatable {
  final int id;
  final String multiCardName;
  final int barSize;
  @FuelsConverter()
  final FuelsEntity fuel;

  const StationColumnFuelEntity({
    this.id = -1,
    this.multiCardName = '',
    this.barSize = 0,
    this.fuel = const FuelsEntity(),
  });

  @override
  List<Object?> get props => [id, multiCardName, barSize, fuel];
}
