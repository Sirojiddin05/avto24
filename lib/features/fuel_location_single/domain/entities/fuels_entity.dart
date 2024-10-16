import 'package:equatable/equatable.dart';

class FuelsEntity extends Equatable {
  const FuelsEntity(
      {this.id = -1,
      this.type = '',
      this.available = false,
      this.lastConfirmedAt = '',
      this.price = -1,
      this.cheapest = false});

  final int id;
  final String type;
  final int price;
  final bool cheapest;
  final bool available;
  final String lastConfirmedAt;

  @override
  List<Object?> get props =>
      [id, type, price, cheapest, available, lastConfirmedAt];
}
