import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_fuel_types_usecase.dart';
import 'package:meta/meta.dart';

part 'fuel_types_event.dart';
part 'fuel_types_state.dart';

class FuelTypesBloc extends Bloc<FuelTypesEvent, FuelTypesState> {
  final GetFuelTypesUseCase getFuelTypesUseCase;
  FuelTypesBloc(this.getFuelTypesUseCase) : super(const FuelTypesState()) {
    on<GetFuelTypesEvent>(_getFuelTypes);
    on<GetMoreFuelTypesEvent>(_getMoreFuelTypes);
  }

  void _getFuelTypes(GetFuelTypesEvent event, Emitter<FuelTypesState> emit) async {
    emit(state.copyWith(getFuelTypesStatus: FormzSubmissionStatus.inProgress));
    final result = await getFuelTypesUseCase.call(state.next);
    if (result.isRight) {
      emit(state.copyWith(
        getFuelTypesStatus: FormzSubmissionStatus.success,
        fuelTypes: [...result.right.results],
        hasMoreToFetch: result.right.next?.isNotEmpty ?? false,
        next: result.right.next ?? '',
      ));
    } else {
      emit(state.copyWith(getFuelTypesStatus: FormzSubmissionStatus.failure));
    }
  }

  void _getMoreFuelTypes(GetMoreFuelTypesEvent event, Emitter<FuelTypesState> emit) async {
    final result = await getFuelTypesUseCase.call(state.next);
    if (result.isRight) {
      final oldList = state.fuelTypes;
      final newList = result.right.results;
      final next = result.right.next;
      emit(
        state.copyWith(
          fuelTypes: [...oldList, ...newList],
          next: next,
          hasMoreToFetch: next != null && next.isNotEmpty,
        ),
      );
    } else {
      emit(state.copyWith(hasMoreToFetch: false, next: ''));
    }
  }
}
