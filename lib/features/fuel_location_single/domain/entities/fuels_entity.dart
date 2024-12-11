import 'package:equatable/equatable.dart';

class FuelsEntity extends Equatable {
  const FuelsEntity({
    this.id = -1,
    this.type = '',
    this.name = '',
    this.category = '',
    this.discount = false,
    this.available = false,
    this.lastConfirmedAt = '',
    this.price = -1,
    this.cheapest = false,
  });

  final int id;
  final String type;
  final String name;
  final String category;
  final int price;
  final bool discount;
  final bool cheapest;
  final bool available;
  final String lastConfirmedAt;

  @override
  List<Object?> get props => [id, type, price, name, category, discount, cheapest, available, lastConfirmedAt];
}

// "id": 24790,
//       "type": "METHANE",
//       "name": "Metan",
//       "category": "METHANE",
//       "price": 3950,
//       "discount": true,
//       "cheapest": false,
//       "available": true,
//       "last_confirmed_at": "2024-12-11T06:19:13.111434+05:00"
