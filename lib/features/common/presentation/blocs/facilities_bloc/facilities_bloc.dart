import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_facilities_usecase.dart';
import 'package:meta/meta.dart';

part 'facilities_event.dart';
part 'facilities_state.dart';

class FacilitiesBloc extends Bloc<FacilitiesEvent, FacilitiesState> {
  final GetFacilitiesUseCase getFacilitiesUseCase;
  FacilitiesBloc(this.getFacilitiesUseCase) : super(const FacilitiesState()) {
    on<GetFacilitiesEvent>((event, emit) async {
      emit(state.copyWith(getFacilitiesStatus: FormzSubmissionStatus.inProgress));
      final result = await getFacilitiesUseCase(NoParams());
      if (result.isRight) {
        emit(
          state.copyWith(
            getFacilitiesStatus: FormzSubmissionStatus.success,
            facilities: result.right,
          ),
        );
      } else {
        emit(
          state.copyWith(
            getFacilitiesStatus: FormzSubmissionStatus.failure,
            errorMessage: result.left.errorMessage,
          ),
        );
      }
    });
  }
}
