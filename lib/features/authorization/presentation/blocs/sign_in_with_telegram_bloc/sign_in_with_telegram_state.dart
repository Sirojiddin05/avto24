part of 'sign_in_with_telegram_bloc.dart';

class SignInWithTelegramState extends Equatable {
  const SignInWithTelegramState({
    this.telegramBotLink = '',
    this.verifyUserStatus = FormzSubmissionStatus.initial,
    this.getTelegramBotLinkStatus = FormzSubmissionStatus.initial,
    this.verifyUserErrorMessage = '',
    this.resendBotLinkStratus = FormzSubmissionStatus.initial,
    this.resendBotLinkErrorMessage = '',
    this.getTelegramBotErrorMessage = '',
    this.code = '',
    this.session = '',
    this.isUserBlocked = false,
    this.isNewUser = false,
  });

  final String telegramBotLink;
  final FormzSubmissionStatus verifyUserStatus;
  final String verifyUserErrorMessage;
  final FormzSubmissionStatus getTelegramBotLinkStatus;
  final String getTelegramBotErrorMessage;
  final FormzSubmissionStatus resendBotLinkStratus;
  final String resendBotLinkErrorMessage;
  final String session;
  final String code;
  final bool isUserBlocked;
  final bool isNewUser;

  SignInWithTelegramState copyWith({
    String? telegramBotLink,
    FormzSubmissionStatus? verifyUserStatus,
    FormzSubmissionStatus? getTelegramBotLinkStatus,
    String? verifyUserErrorMessage,
    FormzSubmissionStatus? resendBotLinkStratus,
    String? resendBotLinkErrorMessage,
    String? code,
    String? session,
    String? getTelegramBotErrorMessage,
    bool? isUserBlocked,
    bool? isNewUser,
  }) {
    return SignInWithTelegramState(
      telegramBotLink: telegramBotLink ?? this.telegramBotLink,
      verifyUserStatus: verifyUserStatus ?? this.verifyUserStatus,
      getTelegramBotLinkStatus: getTelegramBotLinkStatus ?? this.getTelegramBotLinkStatus,
      verifyUserErrorMessage: verifyUserErrorMessage ?? this.verifyUserErrorMessage,
      getTelegramBotErrorMessage: getTelegramBotErrorMessage ?? this.getTelegramBotErrorMessage,
      resendBotLinkStratus: resendBotLinkStratus ?? this.resendBotLinkStratus,
      resendBotLinkErrorMessage: resendBotLinkErrorMessage ?? this.resendBotLinkErrorMessage,
      session: session ?? this.session,
      code: code ?? this.code,
      isUserBlocked: isUserBlocked ?? this.isUserBlocked,
      isNewUser: isNewUser ?? this.isNewUser,
    );
  }

  @override
  List<Object> get props => [
        telegramBotLink,
        verifyUserStatus,
        verifyUserErrorMessage,
        getTelegramBotLinkStatus,
        getTelegramBotErrorMessage,
        resendBotLinkStratus,
        resendBotLinkErrorMessage,
        session,
        code,
        isUserBlocked,
        isNewUser,
      ];
}
