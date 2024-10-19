import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/features/common/domain/usecases/send_contact_detail_usecase.dart';

part 'send_contact_detail_event.dart';
part 'send_contact_detail_state.dart';

class SendContactDetailBloc
    extends Bloc<SendContactDetailEvent, SendContactDetailState> {
  final SendContactDetailUseCase sendContactDetailUseCase =
      SendContactDetailUseCase();

  SendContactDetailBloc() : super(const SendContactDetailState()) {
    on<SendContactEvent>(sendContactDetail);
  }

  sendContactDetail(SendContactEvent event, emit) async {
    emit(state.copyWith(
        sendContactDetailStatus: FormzSubmissionStatus.inProgress));

    final result = await sendContactDetailUseCase.call(SendContactDetailParams(
        stationId: event.id,
        action: event.action,
        contactType: event.contactType));

    if (result.isRight) {
      emit(state.copyWith(
        sendContactDetailStatus: FormzSubmissionStatus.success,
      ));
      event.onSuccess();
    } else {
      emit(state.copyWith(
          sendContactDetailStatus: FormzSubmissionStatus.failure));
    }
  }
}
