part of 'sign_in_with_phone_number_bloc.dart';

@immutable
abstract class SignInWithPhoneNumberEvent {
  const SignInWithPhoneNumberEvent();
}

class ChangePhone extends SignInWithPhoneNumberEvent {
  final String phone;
  const ChangePhone({required this.phone});
}

class SignIn extends SignInWithPhoneNumberEvent {}

class ChangeOTP extends SignInWithPhoneNumberEvent {
  final String otp;
  const ChangeOTP({required this.otp});
}

class VerifyPhoneNumber extends SignInWithPhoneNumberEvent {
  const VerifyPhoneNumber();
}

class CodeAvailableTimeDecreased extends SignInWithPhoneNumberEvent {}

class ResendCode extends SignInWithPhoneNumberEvent {}

class ClearOtp extends SignInWithPhoneNumberEvent {}
