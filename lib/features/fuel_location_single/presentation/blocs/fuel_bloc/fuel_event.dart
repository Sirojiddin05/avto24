part of 'fuel_bloc.dart';

sealed class FuelEvent extends Equatable {
  const FuelEvent();

  @override
  List<Object> get props => [];
}

class GetFuelDetailsEvent extends FuelEvent {
  final int id;

  const GetFuelDetailsEvent({required this.id});
}
class GetFuelDetailsWithoutLoadingEvent extends FuelEvent {
  final int id;

  const GetFuelDetailsWithoutLoadingEvent({required this.id});
}

class GetChangedFuelsEvent extends FuelEvent {
  final String id;

  const GetChangedFuelsEvent(this.id);
}

class SendSaveEvent extends FuelEvent {
  final int id;
  final bool isSaved;

  const SendSaveEvent({required this.isSaved, required this.id});
}

class SendFuelPriceEvent extends FuelEvent {
  final int id;
  final List<Map<String, dynamic>> fuels;

  final Function() onSuccess;

  const SendFuelPriceEvent({
    required this.id,
    required this.fuels,
    required this.onSuccess,
  });
}

class ChangeSavedStateOfLocation extends FuelEvent {
  final bool saved;

  const ChangeSavedStateOfLocation({required this.saved});
}

class SendOpenClosedStatusEvent extends FuelEvent {
  final bool isOpen;
  final int id;
  final VoidCallback onSuccess;
  final ValueChanged<String> onError;

  const SendOpenClosedStatusEvent( {
    required this.isOpen,
    required this.id,
    required this.onSuccess,
    required this.onError,
  });
}

