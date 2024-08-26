part of 'sign_in_with_qr_bloc.dart';

@immutable
sealed class SignInWithQrEvent {
  const SignInWithQrEvent();
}

class SignInWithQr extends SignInWithQrEvent {
  final String token;
  const SignInWithQr({required this.token});
}
