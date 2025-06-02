part of 'fuel_payment_bloc.dart';

@immutable
sealed class FuelPaymentEvent {}

class GetStationColumnsEvent extends FuelPaymentEvent {
  final int id;

  GetStationColumnsEvent(this.id);
}

class GetTransactionIdEvent extends FuelPaymentEvent {
  final Function(bool result) onSuccess;

  GetTransactionIdEvent({required this.onSuccess});
}

class ChangeCurrentColumnEvent extends FuelPaymentEvent {
  final int id;

  ChangeCurrentColumnEvent(this.id);
}

class ChangeCurrentFuelTypeEvent extends FuelPaymentEvent {
  final int type;
  final int row;

  ChangeCurrentFuelTypeEvent(this.type, this.row);
}

class ChangeLitreEvent extends FuelPaymentEvent {
  final num litre;

  ChangeLitreEvent(this.litre);
}
