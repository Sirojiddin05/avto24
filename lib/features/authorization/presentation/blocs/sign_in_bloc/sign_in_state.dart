part of 'sign_in_bloc.dart';

class SignInState extends Equatable {
  const SignInState({
    this.signInStatus = FormzSubmissionStatus.initial,
    this.signInWithQrStatus = FormzSubmissionStatus.initial,
    this.verifyCodeStatus = FormzSubmissionStatus.initial,
    this.resendCodeStatus = FormzSubmissionStatus.initial,
    this.signInErrorMessage = '',
    this.signInWithQrErrorMessage = '',
    this.verifyCodeErrorMessage = '',
    this.resendCodeErrorMessage = '',
    this.verifiedPhone = '',
    this.tempPhone = '',
    this.session = '',
    this.otp = '',
    this.codeAvailableTime = 60,
    this.isUserBlocked = false,
    this.isNewUser = false,
  });

  final FormzSubmissionStatus signInStatus;
  final FormzSubmissionStatus signInWithQrStatus;
  final FormzSubmissionStatus verifyCodeStatus;
  final FormzSubmissionStatus resendCodeStatus;
  final String signInErrorMessage;
  final String signInWithQrErrorMessage;
  final String verifyCodeErrorMessage;
  final String resendCodeErrorMessage;
  final String verifiedPhone;
  final String tempPhone;
  final String session;
  final String otp;
  final int codeAvailableTime;
  final bool isUserBlocked;
  final bool isNewUser;

  SignInState copyWith({
    FormzSubmissionStatus? signInStatus,
    FormzSubmissionStatus? signInWithQrStatus,
    FormzSubmissionStatus? verifyCodeStatus,
    FormzSubmissionStatus? resendCodeStatus,
    String? signInErrorMessage,
    String? verifyCodeErrorMessage,
    String? signInWithQrErrorMessage,
    String? resendCodeErrorMessage,
    String? verifiedPhone,
    String? tempPhone,
    String? session,
    String? otp,
    int? codeAvailableTime,
    bool? isUserBlocked,
    bool? isNewUser,
  }) {
    return SignInState(
      signInStatus: signInStatus ?? this.signInStatus,
      signInWithQrStatus: signInWithQrStatus ?? this.signInWithQrStatus,
      verifyCodeStatus: verifyCodeStatus ?? this.verifyCodeStatus,
      signInErrorMessage: signInErrorMessage ?? this.signInErrorMessage,
      signInWithQrErrorMessage: signInWithQrErrorMessage ?? this.signInWithQrErrorMessage,
      verifyCodeErrorMessage: verifyCodeErrorMessage ?? this.verifyCodeErrorMessage,
      verifiedPhone: verifiedPhone ?? this.verifiedPhone,
      tempPhone: tempPhone ?? this.tempPhone,
      session: session ?? this.session,
      otp: otp ?? this.otp,
      codeAvailableTime: codeAvailableTime ?? this.codeAvailableTime,
      isUserBlocked: isUserBlocked ?? this.isUserBlocked,
      isNewUser: isNewUser ?? this.isNewUser,
      resendCodeStatus: resendCodeStatus ?? this.resendCodeStatus,
      resendCodeErrorMessage: resendCodeErrorMessage ?? this.resendCodeErrorMessage,
    );
  }

  @override
  List<Object> get props => [
        signInStatus,
        signInWithQrStatus,
        verifyCodeStatus,
        resendCodeStatus,
        signInErrorMessage,
        verifyCodeErrorMessage,
        signInWithQrErrorMessage,
        resendCodeErrorMessage,
        verifiedPhone,
        tempPhone,
        session,
        otp,
        codeAvailableTime,
        isUserBlocked,
        isNewUser,
      ];
}
