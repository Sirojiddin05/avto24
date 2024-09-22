part of 'location_tapped_bloc.dart';

class LocationTappedState extends Equatable {
  final ChargeLocationEntity location;

  const LocationTappedState({
    this.location = const ChargeLocationEntity(),
  });

  @override
  List<Object?> get props => [location];
}
