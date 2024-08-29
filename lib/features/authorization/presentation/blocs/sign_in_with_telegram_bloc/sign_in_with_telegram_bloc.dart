import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/features/authorization/domain/usecases/get_telegram_bot_link_usecase.dart';
import 'package:i_watt_app/features/authorization/domain/usecases/login_with_telegram.dart';
import 'package:meta/meta.dart';

part 'sign_in_with_telegram_event.dart';
part 'sign_in_with_telegram_state.dart';

class SignInWithTelegramBloc extends Bloc<SignInWithTelegramEvent, SignInWithTelegramState> {
  final GetTelegramBotLinkUseCase getTelegramBotLinkUseCase;
  final LoginWithTelegramUseCase loginWithTelegramUseCase;
  SignInWithTelegramBloc({
    required this.getTelegramBotLinkUseCase,
    required this.loginWithTelegramUseCase,
  }) : super(const SignInWithTelegramState()) {
    on<GetTelegramBotLinkEvent>(_getTelegramBotLink);
    on<ChangeCodeEvent>(_changeCode);
    on<VerifyTelegramUserEvent>(_verifyTelegramUser);
  }

  void _getTelegramBotLink(GetTelegramBotLinkEvent event, Emitter<SignInWithTelegramState> emit) async {
    print('GetTelegramBotLinkEvent');
    final result = await getTelegramBotLinkUseCase(NoParams());
    if (result.isRight) {
      emit(state.copyWith(telegramBotLink: result.right));
    }
  }

  void _changeCode(ChangeCodeEvent event, Emitter<SignInWithTelegramState> emit) {
    emit(state.copyWith(code: event.code));
  }

  void _verifyTelegramUser(VerifyTelegramUserEvent event, Emitter<SignInWithTelegramState> emit) async {
    emit(state.copyWith(verifyUserStatus: FormzSubmissionStatus.inProgress));
    final result = await loginWithTelegramUseCase(state.code);
    if (result.isRight) {
      emit(state.copyWith(
        verifyUserStatus: FormzSubmissionStatus.success,
      ));
    } else {
      emit(state.copyWith(
        verifyUserStatus: FormzSubmissionStatus.failure,
        verifyUserErrorMessage: result.left.errorMessage,
      ));
    }
  }
}
