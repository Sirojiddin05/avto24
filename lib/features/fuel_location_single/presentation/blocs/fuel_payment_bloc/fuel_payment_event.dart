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

class ChangeCarouselIndexEvent extends FuelPaymentEvent {
  final int index;

  ChangeCarouselIndexEvent(this.index);
}

class ChangeCurrentFuelTypeEvent extends FuelPaymentEvent {
  final int id;
  final int row;

  ChangeCurrentFuelTypeEvent(this.id, this.row);
}

class ChangeLitreEvent extends FuelPaymentEvent {
  final num litre;

  ChangeLitreEvent(this.litre);
}
