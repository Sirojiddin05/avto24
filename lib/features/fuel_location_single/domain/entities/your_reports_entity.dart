import 'package:equatable/equatable.dart';

class YourReportsEntity extends Equatable {
  final int id;
  final bool available;
  final int price;
  final String createdAt;
  final String nextOpenStatusVoteAt;

  const YourReportsEntity({
    this.id = -1,
    this.available = false,
    this.price = 0,
    this.createdAt = '',
    this.nextOpenStatusVoteAt = '',
  });

  @override
  List<Object?> get props => [id, available, price, createdAt, nextOpenStatusVoteAt];
}
