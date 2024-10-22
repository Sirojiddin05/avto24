part of 'location_tapped_bloc.dart';

class LocationTappedState extends Equatable {
  final LocationEntity location;

  const LocationTappedState({
    this.location = const LocationEntity(),
  });

  @override
  List<Object?> get props => [location];
}
