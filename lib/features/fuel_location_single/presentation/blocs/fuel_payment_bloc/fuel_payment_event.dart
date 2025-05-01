part of 'fuel_payment_bloc.dart';

@immutable
sealed class FuelPaymentEvent {}

class ChangeCurrentRowEvent extends FuelPaymentEvent {
  final int row;

  ChangeCurrentRowEvent(this.row);
}

class ChangeLitreEvent extends FuelPaymentEvent {
  final num litre;

  ChangeLitreEvent(this.litre);
}
