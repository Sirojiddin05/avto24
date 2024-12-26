import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/static_page_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_static_page_detail_usecase.dart';

part 'static_page_event.dart';
part 'static_page_state.dart';

class StaticPageBloc extends Bloc<StaticPageEvent, StaticPageState> {
  final GetStaticPageDetailUseCase getStaticPageDetailUseCase = GetStaticPageDetailUseCase();
  StaticPageBloc() : super(const StaticPageState()) {
    on<GetSingleStaticPageEvent>((event, emit) async {
      emit(state.copyWith(status: FormzSubmissionStatus.inProgress));
      final result = await getStaticPageDetailUseCase.call(event.type);
      if (result.isRight) {
        emit(state.copyWith(
          status: FormzSubmissionStatus.success,
          staticPageDetailEntity: result.right,
        ));
      } else {
        emit(state.copyWith(status: FormzSubmissionStatus.failure));
      }
    });
  }
}
