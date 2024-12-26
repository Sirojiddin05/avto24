import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';

part 'location_tapped_event.dart';
part 'location_tapped_state.dart';

class LocationTappedBloc extends Bloc<LocationTappedEvent, LocationTappedState> {
  LocationTappedBloc() : super(const LocationTappedState()) {
    on<NewLocationTappedEvent>((event, emit) {
      emit(LocationTappedState(location: event.location));
    });
  }
}
