import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/login_with_qr_usecase.dart';

part 'sign_in_with_qr_event.dart';
part 'sign_in_with_qr_state.dart';

class SignInWithQrBloc extends Bloc<SignInWithQrEvent, SignInWithQrState> {
  final LoginWithQrUseCase loginWithQrUseCase;
  SignInWithQrBloc(this.loginWithQrUseCase) : super(const SignInWithQrState()) {
    on<SignInWithQr>(_signInWithQrEvent);
  }
  void _signInWithQrEvent(SignInWithQr event, Emitter<SignInWithQrState> emit) async {
    emit(state.copyWith(signInStatus: FormzSubmissionStatus.inProgress));
    final result = await loginWithQrUseCase(event.token);
    if (result.isRight) {
      emit(state.copyWith(signInStatus: FormzSubmissionStatus.success));
    } else {
      emit(state.copyWith(
        signInStatus: FormzSubmissionStatus.failure,
        signInErrorMessage: result.left.errorMessage,
      ));
    }
  }
}
