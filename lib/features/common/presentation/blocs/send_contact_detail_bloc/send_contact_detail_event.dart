part of 'send_contact_detail_bloc.dart';

sealed class SendContactDetailEvent extends Equatable {
  const SendContactDetailEvent();

  @override
  List<Object> get props => [];
}

class SendContactEvent extends SendContactDetailEvent {
  final int id;
  final String action;
  final String contactType;

  final Function() onSuccess;

  const SendContactEvent(
      {required this.id,
      required this.action,
      required this.onSuccess,
      required this.contactType});
}
