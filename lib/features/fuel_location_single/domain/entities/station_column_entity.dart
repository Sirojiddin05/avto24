import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/station_column_fuel_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_fuel_entity.dart';
import 'package:equatable/equatable.dart';

class StationColumnEntity extends Equatable {
  final int id;
  final String name;
  final String multiCardColumnId;
  @StationColumnFuelConverter()
  final List<StationColumnFuelEntity> fuels;

  const StationColumnEntity({this.id = -1, this.name = '', this.multiCardColumnId = '', this.fuels = const []});

  @override
  List<Object?> get props => [id, name, multiCardColumnId, fuels];
}
