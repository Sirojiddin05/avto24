import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/get_telegram_bot_link_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/login_with_telegram.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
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
    on<VerifyTelegramUserEvent>(_verifyTelegramUser, transformer: droppable());
    on<ResendTelegramBotLinkEvent>(_resendTelegramBotLinkEvent);
  }

  void _getTelegramBotLink(GetTelegramBotLinkEvent event, Emitter<SignInWithTelegramState> emit) async {
    emit(state.copyWith(getTelegramBotLinkStatus: FormzSubmissionStatus.inProgress));
    final result = await getTelegramBotLinkUseCase(NoParams());
    if (result.isRight) {
      emit(
        state.copyWith(
          telegramBotLink: result.right['telegram_url'],
          session: result.right['session'],
          getTelegramBotLinkStatus: FormzSubmissionStatus.success,
        ),
      );
    } else {
      emit(
        state.copyWith(
          getTelegramBotLinkStatus: FormzSubmissionStatus.failure,
          getTelegramBotErrorMessage: NavigatorLocaleKeys.did_not_manage_to_do_your_request + NavigatorLocaleKeys.try_again,
        ),
      );
    }
  }

  void _changeCode(ChangeCodeEvent event, Emitter<SignInWithTelegramState> emit) {
    emit(state.copyWith(code: event.code));
  }

  void _verifyTelegramUser(VerifyTelegramUserEvent event, Emitter<SignInWithTelegramState> emit) async {
    emit(state.copyWith(verifyUserStatus: FormzSubmissionStatus.inProgress));
    final result = await loginWithTelegramUseCase({"code": state.code, "session": state.session});
    if (result.isRight) {
      emit(state.copyWith(
        verifyUserStatus: FormzSubmissionStatus.success,
        isNewUser: result.right,
      ));
    } else {
      emit(state.copyWith(
        verifyUserStatus: FormzSubmissionStatus.failure,
        verifyUserErrorMessage: result.left.errorMessage,
      ));
    }
  }

  void _resendTelegramBotLinkEvent(ResendTelegramBotLinkEvent event, Emitter<SignInWithTelegramState> emit) async {
    emit(state.copyWith(resendBotLinkStratus: FormzSubmissionStatus.inProgress));
    final result = await getTelegramBotLinkUseCase(NoParams());
    if (result.isRight) {
      emit(
        state.copyWith(
          telegramBotLink: result.right['telegram_url'],
          session: result.right['session'],
          resendBotLinkStratus: FormzSubmissionStatus.success,
        ),
      );
    } else {
      emit(
        state.copyWith(
          resendBotLinkStratus: FormzSubmissionStatus.failure,
          resendBotLinkErrorMessage:
              NavigatorLocaleKeys.did_not_manage_to_do_your_request.tr() + NavigatorLocaleKeys.try_again.tr(),
        ),
      );
    }
  }
}
