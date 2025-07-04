import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_fuel_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_fuel_station_data_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_transaction_id_use_case.dart';
import 'package:collection/collection.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:meta/meta.dart';

part 'fuel_payment_event.dart';
part 'fuel_payment_state.dart';

class FuelPaymentBloc extends Bloc<FuelPaymentEvent, FuelPaymentState> {
  final GetFuelStationDataUseCase getFuelStationDataUseCase;
  final GetTransactionIdUseCase getTransactionIdUseCase;
  final Future<bool> Function(String paymentId) paymentCallback;

  FuelPaymentBloc(
      {required this.getFuelStationDataUseCase, required this.getTransactionIdUseCase, required this.paymentCallback})
      : super(FuelPaymentState()) {
    on<ChangeCurrentColumnEvent>(_onChangeCurrentColumnEvent);
    on<ChangeCurrentFuelTypeEvent>(_onChangeCurrentFuelTypeEvent);
    on<ChangeLitreEvent>(_onChangeLitreEvent);
    on<GetStationColumnsEvent>(_onGetStationColumnsEvent);
    on<GetTransactionIdEvent>(_onGetTransactionIdEvent);
  }

  Future<void> _onChangeCurrentColumnEvent(ChangeCurrentColumnEvent event, Emitter<FuelPaymentState> emit) async {
    emit(state.copyWith(currentColumnIndex: event.id));
  }

  Future<void> _onChangeCurrentFuelTypeEvent(ChangeCurrentFuelTypeEvent event, Emitter<FuelPaymentState> emit) async {
    emit(state.copyWith(currentFuelType: event.type, selectedColumnIndex: event.row));
  }

  Future<void> _onChangeLitreEvent(ChangeLitreEvent event, Emitter<FuelPaymentState> emit) async {
    emit(state.copyWith(litre: event.litre));
  }

  Future<void> _onGetStationColumnsEvent(GetStationColumnsEvent event, Emitter<FuelPaymentState> emit) async {
    emit(state.copyWith(getStationColumnsStatus: FormzSubmissionStatus.inProgress));

    final result = await getFuelStationDataUseCase.call(event.id);
    if (result.isRight) {
      final columns = result.right.results.where((element) => element.fuels.isNotEmpty);
      emit(
        state.copyWith(
          getStationColumnsStatus: FormzSubmissionStatus.success,
          stationColumns: columns.toList(),
          stationId: event.id,
          currentColumnIndex: 0,
          currentFuelType: -1,
          transactionId: '',
          litre: 20,
          getTransactionIdStatus: FormzSubmissionStatus.initial,
        ),
      );
    } else if (result.isLeft) {
      emit(state.copyWith(getStationColumnsStatus: FormzSubmissionStatus.failure));
    }
  }

  Future<void> _onGetTransactionIdEvent(GetTransactionIdEvent event, Emitter<FuelPaymentState> emit) async {
    emit(state.copyWith(getTransactionIdStatus: FormzSubmissionStatus.inProgress));

    final result = await getTransactionIdUseCase.call((
      columnFuelId: state.columnType.id,
      litre: state.litre,
      amount: state.litre * state.columnType.fuel.price,
    ));
    if (result.isRight) {
      emit(
        state.copyWith(
          getTransactionIdStatus: FormzSubmissionStatus.success,
          transactionId: result.right,
        ),
      );
      await paymentCallback(result.right).then((value) => event.onSuccess(value));
    } else if (result.isLeft) {
      emit(state.copyWith(
        getTransactionIdStatus: FormzSubmissionStatus.failure,
        getTransactionIdErrorMessage: result.left.errorMessage,
      ));
    }
  }
}
