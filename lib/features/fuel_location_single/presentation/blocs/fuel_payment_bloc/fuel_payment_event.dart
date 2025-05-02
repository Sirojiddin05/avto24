part of 'fuel_payment_bloc.dart';

@immutable
sealed class FuelPaymentEvent {}

class GetStationColumnsEvent extends FuelPaymentEvent {
  final int id;

  GetStationColumnsEvent(this.id);
}

class GetTransactionIdEvent extends FuelPaymentEvent {}

class ChangeCurrentRowEvent extends FuelPaymentEvent {
  final int row;

  ChangeCurrentRowEvent(this.row);
}

class ChangeCurrentFuelTypeEvent extends FuelPaymentEvent {
  final int id;

  ChangeCurrentFuelTypeEvent(this.id);
}

class ChangeLitreEvent extends FuelPaymentEvent {
  final num litre;

  ChangeLitreEvent(this.litre);
}
