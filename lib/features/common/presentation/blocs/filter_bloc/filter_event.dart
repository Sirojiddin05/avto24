part of 'filter_bloc.dart';

@immutable
abstract class FilterEvent {
  const FilterEvent();
}

class SelectTemporaryConnectorTypeEvent extends FilterEvent {
  const SelectTemporaryConnectorTypeEvent({required this.connectorTypes});

  final List<int> connectorTypes;
}

class SelectChargingTypeEvent extends FilterEvent {
  const SelectChargingTypeEvent();
}

class SelectStatusesEvent extends FilterEvent {
  const SelectStatusesEvent({required this.statuses});

  final List<String> statuses;
}

class SelectTemporaryPowerTypeEvent extends FilterEvent {
  const SelectTemporaryPowerTypeEvent({required this.powerType});

  final int powerType;
}

class SetPageEvent extends FilterEvent {
  const SetPageEvent({required this.page});

  final int page;
}

class ClearFilterEvent extends FilterEvent {
  const ClearFilterEvent();
}

class SelectTemporaryPetrolTypeEvent extends FilterEvent {
  final String gasolineKey;

  const SelectTemporaryPetrolTypeEvent({required this.gasolineKey});
}

class SelectPetrolTypeEvent extends FilterEvent {}

class SelectOtherFuelTypeEvent extends FilterEvent {
  final String otherFuelKey;

  const SelectOtherFuelTypeEvent({required this.otherFuelKey});
}

class SetSecondPageType extends FilterEvent {
  final int page;

  const SetSecondPageType({required this.page});
}

class TemporaryStatesClearedEvent extends FilterEvent {

  const TemporaryStatesClearedEvent();
}
