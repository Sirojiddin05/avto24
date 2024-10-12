part of 'sign_in_with_telegram_bloc.dart';

@immutable
sealed class SignInWithTelegramEvent {
  const SignInWithTelegramEvent();
}

class GetTelegramBotLinkEvent extends SignInWithTelegramEvent {}

class ChangeCodeEvent extends SignInWithTelegramEvent {
  final String code;
  const ChangeCodeEvent({required this.code});
}

class VerifyTelegramUserEvent extends SignInWithTelegramEvent {
  const VerifyTelegramUserEvent();
}

class ResendTelegramBotLinkEvent extends SignInWithTelegramEvent {}
