part of 'sign_in_with_telegram_bloc.dart';

class SignInWithTelegramState extends Equatable {
  const SignInWithTelegramState({
    this.telegramBotLink = '',
    this.verifyUserStatus = FormzSubmissionStatus.initial,
    this.verifyUserErrorMessage = '',
    this.code = '',
    this.isUserBlocked = false,
  });

  final String telegramBotLink;
  final FormzSubmissionStatus verifyUserStatus;
  final String verifyUserErrorMessage;
  final String code;
  final bool isUserBlocked;

  SignInWithTelegramState copyWith({
    String? telegramBotLink,
    FormzSubmissionStatus? verifyUserStatus,
    String? verifyUserErrorMessage,
    String? code,
    bool? isUserBlocked,
  }) {
    return SignInWithTelegramState(
      telegramBotLink: telegramBotLink ?? this.telegramBotLink,
      verifyUserStatus: verifyUserStatus ?? this.verifyUserStatus,
      verifyUserErrorMessage: verifyUserErrorMessage ?? this.verifyUserErrorMessage,
      code: code ?? this.code,
      isUserBlocked: isUserBlocked ?? this.isUserBlocked,
    );
  }

  @override
  List<Object> get props => [
        telegramBotLink,
        verifyUserStatus,
        verifyUserErrorMessage,
        code,
        isUserBlocked,
      ];
}
