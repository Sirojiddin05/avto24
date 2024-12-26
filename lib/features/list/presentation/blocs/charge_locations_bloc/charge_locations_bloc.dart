import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/get_charge_locations_param_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/get_charge_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:rxdart/transformers.dart';

part 'charge_locations_event.dart';
part 'charge_locations_state.dart';

class LocationsBloc extends Bloc<LocationsEvent, LocationsState> {
  final GetChargeLocationsUseCase getChargeLocationsUseCase;
  final SaveUnSaveStreamUseCase saveStreamUseCase;

  late final StreamSubscription<LocationEntity> chargeLocationSaveSubscription;

  LocationsBloc({
    required this.getChargeLocationsUseCase,
    required this.saveStreamUseCase,
  }) : super(LocationsState(
          selectedPetrolTypes: StorageRepository.getList(StorageKeys.filteredPetrolTypes),
          selectedOtherFuelTypes: StorageRepository.getList(StorageKeys.filteredOtherFuelTypes),
          selectedConnectorTypes:
              StorageRepository.getList(StorageKeys.filteredConnectors).map((e) => int.parse(e)).toList(),
          selectedPowerTypes:
              StorageRepository.getList(StorageKeys.filteredPowerTypes).map((e) => int.parse(e)).toList(),
        )) {
    chargeLocationSaveSubscription = saveStreamUseCase.call(NoParams()).listen((location) {
      if (!isClosed) {
        add(ChangeSavedStateOfLocation(location: location));
      }
    });
    on<GetLocationsEvent>(_getLocations, transformer: debounce(const Duration(milliseconds: 300)));
    on<GetMoreLocationsEvent>(_getMoreLocations);
    on<SetSearchPatternEvent>(_setSearchPattern);
    on<FilterSetEvent>(_setFilter);
    on<SetFavouriteEvent>(_setFavouriteEvent);
    on<ChangeSavedStateOfLocation>(_setSavedState, transformer: droppable());
  }

  void _getLocations(GetLocationsEvent event, Emitter<LocationsState> emit) async {
    emit(state.copyWith(getChargeLocationsStatus: FormzSubmissionStatus.inProgress));
    final longitude = state.longitude == -1 ? StorageRepository.getDouble(StorageKeys.longitude) : state.longitude;
    final latitude = state.longitude == -1 ? StorageRepository.getDouble(StorageKeys.latitude) : state.latitude;
    await StorageRepository.putList(StorageKeys.filteredPetrolTypes, state.selectedPetrolTypes);
    await StorageRepository.putList(StorageKeys.filteredOtherFuelTypes, state.selectedOtherFuelTypes);
    await StorageRepository.putList(
        StorageKeys.filteredConnectors, state.selectedConnectorTypes.map((e) => e.toString()).toList());
    await StorageRepository.putList(
        StorageKeys.filteredPowerTypes, state.selectedPowerTypes.map((e) => e.toString()).toList());
    final result = await getChargeLocationsUseCase.call(
      GetLocationParamEntity(
        powerType: state.selectedPowerTypes,
        otherFuelTypes: state.selectedOtherFuelTypes,
        petrolTypes: state.selectedPetrolTypes,
        connectorType: state.selectedConnectorTypes,
        searchPattern: state.searchPattern,
        longitude: longitude,
        latitude: latitude,
        isFavourite: state.isFavourite,
        locationStatuses: state.selectedStatuses,
      ),
    );
    if (result.isRight) {
      emit(state.copyWith(
        getChargeLocationsStatus: FormzSubmissionStatus.success,
        locations: [...result.right.results],
        fetchMore: result.right.next?.isNotEmpty ?? false,
        next: result.right.next ?? '',
      ));
    } else {
      emit(state.copyWith(getChargeLocationsStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getMoreLocations(GetMoreLocationsEvent event, Emitter<LocationsState> emit) async {
    final result = await getChargeLocationsUseCase.call(
      GetLocationParamEntity(
        powerType: state.selectedPowerTypes,
        connectorType: state.selectedConnectorTypes,
        searchPattern: state.searchPattern,
        isFavourite: true,
        next: state.next,
      ),
    );
    if (result.isRight) {
      final oldList = state.locations;
      final newList = result.right.results;
      final next = result.right.next;
      emit(state.copyWith(
        locations: [...oldList, ...newList],
        next: next,
        fetchMore: next != null && next.isNotEmpty,
      ));
    } else {
      emit(state.copyWith(fetchMore: false, next: ''));
    }
  }

  void _setSearchPattern(SetSearchPatternEvent event, Emitter<LocationsState> emit) {
    emit(state.copyWith(searchPattern: event.pattern));
    if (event.pattern.isNotEmpty) {
      add(const GetLocationsEvent());
    }
  }

  void _setFilter(FilterSetEvent event, Emitter<LocationsState> emit) async {
    emit(state.copyWith(
      selectedConnectorTypes: event.connectorTypes,
      selectedPowerTypes: event.powerTypes,
      selectedStatuses: event.locationStatuses,
      selectedOtherFuelTypes: event.otherFuelTypes,
      selectedPetrolTypes: event.petrolTypes,
    ));

    add(const GetLocationsEvent());
  }

  void _setFavouriteEvent(SetFavouriteEvent event, Emitter<LocationsState> emit) {
    emit(state.copyWith(isFavourite: event.isFavourite));
    add(const GetLocationsEvent());
  }

  void _setSavedState(ChangeSavedStateOfLocation event, Emitter<LocationsState> emit) {
    if (!state.isFavourite) {
      return;
    }
    final oldList = [...state.locations];
    if (event.location.isFavorite) {
      oldList.add(event.location);
    } else {
      oldList.removeWhere((element) => element.id == event.location.id);
    }
    emit(state.copyWith(locations: oldList));
  }

  // void _setVendorEvent(SetSingleVendorEvent event, Emitter<LocationsState> emit) async {
  //   emit(state.copyWith(getChargeLocationsStatus: FormzSubmissionStatus.inProgress));
  //   final vendor = await getVendorSingleUseCase.call(event.vendor);
  //   if (vendor.isRight) {
  //     emit(state.copyWith(selectedVendors: [vendor.right]));
  //   }
  //   add(const GetLocationsEvent());
  // }

  EventTransformer<MyEvent> debounce<MyEvent>(Duration duration) =>
      (events, mapper) => events.debounceTime(duration).flatMap(mapper);
}
