part of 'sign_in_with_qr_bloc.dart';

class SignInWithQrState extends Equatable {
  const SignInWithQrState({
    this.signInStatus = FormzSubmissionStatus.initial,
    this.signInErrorMessage = '',
  });

  final FormzSubmissionStatus signInStatus;
  final String signInErrorMessage;

  SignInWithQrState copyWith({
    FormzSubmissionStatus? signInStatus,
    String? signInErrorMessage,
  }) {
    return SignInWithQrState(
      signInStatus: signInStatus ?? this.signInStatus,
      signInErrorMessage: signInErrorMessage ?? this.signInErrorMessage,
    );
  }

  @override
  List<Object> get props => [
        signInStatus,
        signInErrorMessage,
      ];
}
