import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'fuel_payment_event.dart';
part 'fuel_payment_state.dart';

class FuelPaymentBloc extends Bloc<FuelPaymentEvent, FuelPaymentState> {
  num price = 8500;
  FuelPaymentBloc() : super(FuelPaymentState()) {
    on<ChangeCurrentRowEvent>(_onChangeCurrentRowEvent);
    on<ChangeLitreEvent>(_onChangeLitreEvent);
  }

  Future<void> _onChangeCurrentRowEvent(ChangeCurrentRowEvent event, Emitter<FuelPaymentState> emit) async {
    emit(state.copyWith(currentRow: event.row));
  }

  Future<void> _onChangeLitreEvent(ChangeLitreEvent event, Emitter<FuelPaymentState> emit) async {
    emit(state.copyWith(litre: event.litre));
  }
}
