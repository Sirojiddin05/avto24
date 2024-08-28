import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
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
    on<SignInWithTelegramEvent>((event, emit) {});
  }

  void _getTelegramBotLink() {
    emit(state.copyWith());
  }
}
