import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'location_service_event.dart';
part 'location_service_state.dart';

class LocationServiceBloc extends Bloc<LocationServiceEvent, LocationServiceState> {
  LocationServiceBloc() : super(LocationServiceInitial()) {
    on<LocationServiceEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
