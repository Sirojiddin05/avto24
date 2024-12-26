import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/changed_fuel_data_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_changed_fuels_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_company_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/send_fuel_price.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/send_open_closed_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/send_save_use_case.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';

part 'fuel_event.dart';

part 'fuel_state.dart';

class FuelBloc extends Bloc<FuelEvent, FuelSingleState> {
  final GetFuelDetailUseCase getFuelDetailUseCase;
  final SendSaveUseCase sendSaveUseCase;
  final SendFuelPriceUseCase sendFuelPriceUseCase;
  final SaveUnSaveStreamUseCase saveStreamUseCase;
  final GetChangedFuelsUseCase getChangedFuelsUseCase;
  final SendOpenClosedUseCase sendOpenClosedUseCase;
  late final StreamSubscription<LocationEntity> chargeLocationSaveSubscription;

  FuelBloc({
    required this.getFuelDetailUseCase,
    required this.sendSaveUseCase,
    required this.sendFuelPriceUseCase,
    required this.saveStreamUseCase,
    required this.getChangedFuelsUseCase,
    required this.sendOpenClosedUseCase,
  }) : super(const FuelSingleState()) {
    chargeLocationSaveSubscription = saveStreamUseCase.call(NoParams()).listen((location) {
      if (!isClosed && location.id == state.fuelDetail.id) {
        add(ChangeSavedStateOfLocation(saved: location.isFavorite));
      }
    });
    on<GetFuelDetailsEvent>(_getCompanyDetails);
    on<GetFuelDetailsWithoutLoadingEvent>((event, emit) async {
      final result = await getFuelDetailUseCase.call(event.id);
      if (result.isRight) {
        emit(state.copyWith(
          fuelDetail: result.right,
        ));
      }
    });
    on<GetChangedFuelsEvent>(_getChangedFuels);
    on<SendSaveEvent>(_sendSave);
    on<SendFuelPriceEvent>(_sendFuelPrice);
    on<SendOpenClosedStatusEvent>(_sendOpenClosed);
    on<ChangeSavedStateOfLocation>(_changeSavedStateOfLocation);
  }

  _getChangedFuels(GetChangedFuelsEvent event, emit) async {
    final result = await getChangedFuelsUseCase.call(event.id);
    emit(state.copyWith(changedFuels: result.right));
  }

  _getCompanyDetails(GetFuelDetailsEvent event, emit) async {
    emit(state.copyWith(fuelDetailStatus: FormzSubmissionStatus.inProgress));
    final result = await getFuelDetailUseCase.call(event.id);

    if (result.isRight) {
      emit(state.copyWith(
        fuelDetail: result.right,
        fuelDetailStatus: FormzSubmissionStatus.success,
      ));
    } else {
      emit(state.copyWith(
        fuelDetailStatus: FormzSubmissionStatus.failure,
      ));
    }
  }

  _sendSave(SendSaveEvent event, emit) async {
    emit(state.copyWith(sendSaveStatus: FormzSubmissionStatus.inProgress));
    final result = await sendSaveUseCase.call(SendSaveParams(id: event.id, isSaved: event.isSaved));
    if (result.isRight) {
      emit(
        state.copyWith(
          sendSaveStatus: FormzSubmissionStatus.success,
        ),
      );
    } else {
      emit(
        state.copyWith(
          sendSaveStatus: FormzSubmissionStatus.failure,
        ),
      );
    }
  }

  _sendFuelPrice(SendFuelPriceEvent event, emit) async {
    emit(state.copyWith(sendFuelStatus: FormzSubmissionStatus.inProgress));

    final result = await sendFuelPriceUseCase.call(SendFuelPriceParams(id: event.id, fuels: event.fuels));

    if (result.isRight) {
      emit(state.copyWith(sendFuelStatus: FormzSubmissionStatus.success));
      final data = {
        "date": DateTime.now().millisecondsSinceEpoch,
        "changed_fuels": event.fuels,
      };
      StorageRepository.putString("${StorageKeys.changedFuelTypes}${event.id}", json.encode(data));
      List<ChangedFuelDataEntity> list = [];
      for (var i in event.fuels) {
        list.add(ChangedFuelDataModel.fromJson(i));
      }
      emit(state.copyWith(changedFuels: list));
      event.onSuccess();
    } else {
      emit(state.copyWith(sendFuelStatus: FormzSubmissionStatus.failure));
    }
  }

  void _changeSavedStateOfLocation(ChangeSavedStateOfLocation event, emit) {
    emit(state.copyWith(fuelDetail: state.fuelDetail.copyWith(isFavorite: event.saved)));
  }

  void _sendOpenClosed(SendOpenClosedStatusEvent event, emit) async {
    emit(state.copyWith(sendOpenClosedStatus: FormzSubmissionStatus.inProgress));
    final result = await sendOpenClosedUseCase.call(
      SendOpenClosedParams(
        location: event.id,
        isOpen: event.isOpen,
      ),
    );
    if (result.isRight) {
      event.onSuccess();
      final fuelSingle = await getFuelDetailUseCase.call(event.id);
      emit(state.copyWith(fuelDetail: fuelSingle.right, sendOpenClosedStatus: FormzSubmissionStatus.success));
    } else {
      emit(state.copyWith(sendOpenClosedStatus: FormzSubmissionStatus.failure));
      event.onError(result.left.errorMessage);
    }
  }
}
