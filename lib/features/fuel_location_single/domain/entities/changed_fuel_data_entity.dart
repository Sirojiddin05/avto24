import 'package:equatable/equatable.dart';

class ChangedFuelDataEntity extends Equatable {
  final int fuel;
  final bool? available;
  final int price;

  const ChangedFuelDataEntity({this.fuel = -1, this.available, this.price = -1});

  @override
  List<Object?> get props => [fuel, available, price];
}
