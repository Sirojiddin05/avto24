import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/entities/verify_code_params_entity.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/login_with_phone_number_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/login_with_qr_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/verify_phone_number_usecase.dart';

part 'sign_in_with_phone_number_event.dart';
part 'sign_in__with_phone_number_state.dart';

class SignInWithPhoneNumberBloc extends Bloc<SignInWithPhoneNumberEvent, SignInWithPhoneNumberState> {
  final LoginWithPhoneNumberUseCase signInUseCase;
  final VerifyPhoneNumberUseCase verifyCodeUseCase;
  Timer _otpTimer = Timer(Duration.zero, () {});

  SignInWithPhoneNumberBloc({
    required this.signInUseCase,
    required this.verifyCodeUseCase,
  }) : super(const SignInWithPhoneNumberState()) {
    on<ChangePhone>(_changePhone);
    on<SignIn>(_signIn);
    on<ChangeOTP>(_changeOTP);
    on<VerifyPhoneNumber>(_verifyPhoneNumber);
    on<CodeAvailableTimeDecreased>(_onCodeAvailableTimeDecreased);
    on<ResendCode>(_onResendCode);
  }

  void _changePhone(ChangePhone event, Emitter<SignInWithPhoneNumberState> emit) {
    emit(state.copyWith(tempPhone: event.phone));
  }

  void _signIn(SignIn event, Emitter<SignInWithPhoneNumberState> emit) async {
    emit(state.copyWith(signInStatus: FormzSubmissionStatus.inProgress));
    if (state.tempPhone != state.verifiedPhone || state.codeAvailableTime == 0) {
      final result = await signInUseCase(state.tempPhone);
      if (result.isRight) {
        emit(
          state.copyWith(
            signInStatus: FormzSubmissionStatus.success,
            verifiedPhone: state.tempPhone,
            session: result.right,
            codeAvailableTime: 60,
          ),
        );
        _setTimer();
      } else {
        emit(state.copyWith(
          signInStatus: FormzSubmissionStatus.failure,
          signInErrorMessage: result.left.errorMessage,
        ));
      }
    } else {
      emit(state.copyWith(
        signInStatus: FormzSubmissionStatus.success,
      ));
    }
  }

  void _changeOTP(ChangeOTP event, Emitter<SignInWithPhoneNumberState> emit) {
    emit(state.copyWith(otp: event.otp));
  }

  void _verifyPhoneNumber(VerifyPhoneNumber event, Emitter<SignInWithPhoneNumberState> emit) async {
    emit(state.copyWith(verifyCodeStatus: FormzSubmissionStatus.inProgress));
    final result = await verifyCodeUseCase(VerifyPhoneNumberParams(
      code: state.otp,
      phone: state.verifiedPhone,
      session: state.session,
      type: 'login_sms_verification',
    ));
    if (result.isRight) {
      emit(state.copyWith(
        verifyCodeStatus: FormzSubmissionStatus.success,
        isNewUser: result.right,
      ));
    } else {
      final error = result.left;
      final isUserBlocked = error is ServerFailure && error.error.contains('user_is_blocked');
      emit(state.copyWith(
        verifyCodeStatus: FormzSubmissionStatus.failure,
        verifyCodeErrorMessage: result.left.errorMessage,
        isUserBlocked: isUserBlocked,
      ));
    }
  }

  void _setTimer() {
    if (_otpTimer.isActive) {
      _otpTimer.cancel();
    }
    _otpTimer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (state.codeAvailableTime == 0) {
        timer.cancel();
      }
      add(CodeAvailableTimeDecreased());
    });
  }

  void _onCodeAvailableTimeDecreased(CodeAvailableTimeDecreased event, Emitter<SignInWithPhoneNumberState> emit) {
    if (state.codeAvailableTime > 0) {
      emit(state.copyWith(codeAvailableTime: state.codeAvailableTime - 1));
    }
  }

  void _onResendCode(ResendCode event, Emitter<SignInWithPhoneNumberState> emit) async {
    emit(state.copyWith(resendCodeStatus: FormzSubmissionStatus.inProgress));
    final result = await signInUseCase(state.tempPhone);
    if (result.isRight) {
      emit(
        state.copyWith(
          resendCodeStatus: FormzSubmissionStatus.success,
          verifiedPhone: state.tempPhone,
          session: result.right,
          codeAvailableTime: 60,
        ),
      );
      _setTimer();
    } else {
      emit(state.copyWith(
        resendCodeStatus: FormzSubmissionStatus.failure,
        resendCodeErrorMessage: result.left.errorMessage,
      ));
    }
  }
}
