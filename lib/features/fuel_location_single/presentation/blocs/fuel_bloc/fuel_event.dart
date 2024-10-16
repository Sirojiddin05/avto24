part of 'fuel_bloc.dart';

sealed class FuelEvent extends Equatable {
  const FuelEvent();

  @override
  List<Object> get props => [];
}

class GetFuelDetailsEvent extends FuelEvent {
  final int id;
  final Function() onSuccess;

  const GetFuelDetailsEvent({required this.onSuccess, required this.id});
}

class SendSaveEvent extends FuelEvent {
  final int id;
  final bool isSaved;

  const SendSaveEvent({required this.isSaved, required this.id});
}
