import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/usecases/get_company_use_case.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/usecases/send_fuel_price.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/usecases/send_save_use_case.dart';
import 'package:i_watt_app/service_locator.dart';

part 'fuel_event.dart';
part 'fuel_state.dart';

class FuelBloc extends Bloc<FuelEvent, FuelSingleState> {
  final GetFuelDetailUseCase getFuelDetailUseCase =
      GetFuelDetailUseCase(repository: serviceLocator<FuelRepositoryImpl>());
  final SendSaveUseCase sendSaveUseCase = SendSaveUseCase();
  final SendFuelPriceUseCase sendFuelPriceUseCase = SendFuelPriceUseCase();

  FuelBloc() : super(const FuelSingleState()) {
    on<GetFuelDetailsEvent>(_getCompanyDetails);
    on<SendSaveEvent>(sendSave);
    on<SendFuelPriceEvent>(sendFuelPrice);
  }

  _getCompanyDetails(GetFuelDetailsEvent event, emit) async {
    emit(state.copyWith(fuelDetailStatus: FormzSubmissionStatus.inProgress));
    final result = await getFuelDetailUseCase.call(FuelDetailParams(
        id: event.id,
        lat: StorageRepository.getDouble(StorageKeys.latitude),
        long: StorageRepository.getDouble(StorageKeys.longitude)));
    if (result.isRight) {
      emit(state.copyWith(
        fuelDetail: result.right,
        fuelDetailStatus: FormzSubmissionStatus.success,
      ));
      event.onSuccess();
    } else {
      emit(state.copyWith(
        fuelDetailStatus: FormzSubmissionStatus.failure,
      ));
    }
  }

  sendSave(SendSaveEvent event, emit) async {
    emit(state.copyWith(sendSaveStatus: FormzSubmissionStatus.inProgress));
    final result = await sendSaveUseCase
        .call(SendSaveParams(id: event.id, isSaved: event.isSaved));
    if (result.isRight) {
      emit(state.copyWith(
        sendSaveStatus: FormzSubmissionStatus.success,
      ));
    } else {
      emit(state.copyWith(sendSaveStatus: FormzSubmissionStatus.failure));
    }
  }

  sendFuelPrice(SendFuelPriceEvent event, emit) async {
    emit(state.copyWith(sendFuelStatus: FormzSubmissionStatus.inProgress));

    final result = await sendFuelPriceUseCase
        .call(SendFuelPriceParams(id: event.id, fuels: event.fuels));

    if (result.isRight) {
      emit(state.copyWith(
        sendFuelStatus: FormzSubmissionStatus.success,
      ));
      event.onSuccess();
    } else {
      emit(state.copyWith(sendFuelStatus: FormzSubmissionStatus.failure));
    }
  }
}
