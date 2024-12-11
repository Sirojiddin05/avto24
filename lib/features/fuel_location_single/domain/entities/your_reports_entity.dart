import 'package:equatable/equatable.dart';

class YourReportsEntity extends Equatable {
  final int fuel;
  final bool available;
  final int price;
  final String createdAt;
  final String nextReportAt;

  const YourReportsEntity({
    this.fuel = -1,
    this.available = false,
    this.price = 0,
    this.createdAt = '',
    this.nextReportAt = '',
  });

  @override
  List<Object?> get props => [fuel, available, price, createdAt, nextReportAt];
}
