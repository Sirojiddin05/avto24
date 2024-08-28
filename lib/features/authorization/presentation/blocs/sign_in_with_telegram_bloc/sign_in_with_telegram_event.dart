part of 'sign_in_with_telegram_bloc.dart';

@immutable
sealed class SignInWithTelegramEvent {}

class GetTelegramBotLinkEvent extends SignInWithTelegramEvent {}

class ChangeCodeEvent extends SignInWithTelegramEvent {
  final String code;
  ChangeCodeEvent({required this.code});
}

class VerifyUserEvent extends SignInWithTelegramEvent {
  VerifyUserEvent();
}
