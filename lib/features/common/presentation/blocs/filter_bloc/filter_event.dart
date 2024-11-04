part of 'filter_bloc.dart';

@immutable
abstract class FilterEvent {
  const FilterEvent();
}

class SelectTemporaryConnectorTypeEvent extends FilterEvent {
  const SelectTemporaryConnectorTypeEvent({required this.connectorTypes});
  final List<int> connectorTypes;
}

class SelectTemporaryPowerTypeEvent extends FilterEvent {
  const SelectTemporaryPowerTypeEvent({required this.powerType});
  final int powerType;
}

class SelectTemporaryPetrolTypeEvent extends FilterEvent {
  final String gasolineKey;
  const SelectTemporaryPetrolTypeEvent({required this.gasolineKey});
}

class SelectTemporaryOtherFuelTypeEvent extends FilterEvent {
  final String otherFuelKey;
  const SelectTemporaryOtherFuelTypeEvent({required this.otherFuelKey});
}

class SelectTemporaryStatusesEvent extends FilterEvent {
  const SelectTemporaryStatusesEvent({required this.statuses});
  final List<String> statuses;
}

class SetPageEvent extends FilterEvent {
  const SetPageEvent({required this.page});
  final int page;
}

class SetSecondPageType extends FilterEvent {
  final int page;

  const SetSecondPageType({required this.page});
}

class TemporaryStatesClearedEvent extends FilterEvent {
  const TemporaryStatesClearedEvent();
}

class FilterClearedEvent extends FilterEvent {}

class SetFilterEvent extends FilterEvent {}

class SynchronizeActualWithTemporary extends FilterEvent {}

class SetFuelTypesEvent extends FilterEvent {
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;

  const SetFuelTypesEvent({
    required this.petrolTypes,
    required this.otherFuelTypes,
  });
}
