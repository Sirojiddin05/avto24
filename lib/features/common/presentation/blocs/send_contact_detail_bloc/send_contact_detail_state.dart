part of 'send_contact_detail_bloc.dart';

class SendContactDetailState extends Equatable {
  final FormzSubmissionStatus sendContactDetailStatus;

  const SendContactDetailState({
    this.sendContactDetailStatus = FormzSubmissionStatus.initial,
  });

  @override
  List<Object?> get props => [sendContactDetailStatus];

  SendContactDetailState copyWith({
    FormzSubmissionStatus? sendContactDetailStatus,
  }) {
    return SendContactDetailState(
      sendContactDetailStatus:
          sendContactDetailStatus ?? this.sendContactDetailStatus,
    );
  }
}
