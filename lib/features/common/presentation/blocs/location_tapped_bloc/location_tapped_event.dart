part of 'location_tapped_bloc.dart';

@immutable
abstract class LocationTappedEvent {}

class NewLocationTappedEvent extends LocationTappedEvent {
  final LocationEntity location;

  NewLocationTappedEvent(this.location);
}
