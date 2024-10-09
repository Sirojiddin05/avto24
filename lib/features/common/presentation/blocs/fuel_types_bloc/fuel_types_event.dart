part of 'fuel_types_bloc.dart';

@immutable
abstract class FuelTypesEvent {
  const FuelTypesEvent();
}

class GetFuelTypesEvent extends FuelTypesEvent {
  const GetFuelTypesEvent();
}

class GetMoreFuelTypesEvent extends FuelTypesEvent {
  const GetMoreFuelTypesEvent();
}
