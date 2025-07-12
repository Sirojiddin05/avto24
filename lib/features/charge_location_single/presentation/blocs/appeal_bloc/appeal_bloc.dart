import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/send_appeal_param_entity.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/usecases/get_appeals_usecase.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/usecases/send_appeal_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

part 'appeal_event.dart';

part 'appeal_state.dart';

class AppealBloc extends Bloc<AppealEvent, AppealState> {
  final String stationType;
  final SendAppealsUseCase chargerAppealUseCase;
  final GetAppealsUseCase getAppealsUseCase;

  AppealBloc({
    required this.chargerAppealUseCase,
    required this.getAppealsUseCase,
    required this.stationType,
  }) : super(const AppealState()) {
    on<GetAppealsEvent>((event, emit) async {
      emit(state.copyWith(getAppealsStatus: FormzSubmissionStatus.inProgress));

      final result = await getAppealsUseCase.call(GetAppealsParams(next: '', stationType: stationType));
      if (result.isRight) {
        final newList = [
          ...result.right.results,
          IdNameEntity(name: NavigatorLocaleKeys.other_reason, id: 0),
        ];

        emit(state.copyWith(
          getAppealsStatus: FormzSubmissionStatus.success,
          appeals: newList,
          next: result.right.next,
          fetchMore: result.right.next != null,
        ));
      } else {
        emit(state.copyWith(getAppealsStatus: FormzSubmissionStatus.failure));
      }
    });

    on<SendAppealEvent>((event, emit) async {
      emit(state.copyWith(sendAppealStatus: FormzSubmissionStatus.inProgress));
      final result = await chargerAppealUseCase.call(
        SendAppealParams(
          location: event.location,
          appeal: event.text,
          appealId: event.appealType,
          stationType: stationType,
        ),
      );
      if (result.isRight) {
        emit(state.copyWith(sendAppealStatus: FormzSubmissionStatus.success));
      } else {
        if (result.left.errorMessage == NavigatorLocaleKeys.did_not_manage_to_do_your_request) {
          emit(state.copyWith(
              sendAppealStatus: FormzSubmissionStatus.failure,
              sendErrorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request));
        } else {
          emit(state.copyWith(sendAppealStatus: FormzSubmissionStatus.failure, sendErrorMessage: result.left.errorMessage));
        }
      }
    });
  }
}
