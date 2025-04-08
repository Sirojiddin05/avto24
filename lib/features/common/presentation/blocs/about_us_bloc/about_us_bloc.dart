import 'package:avto_24_navigator_package/features/common/domain/usecases/get_telegram_link_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/about_us_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/help_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_about_us_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/get_help_usecase.dart';

part 'about_us_event.dart';
part 'about_us_state.dart';

class AboutUsBloc extends Bloc<AboutUsEvent, AboutUsState> {
  final GetAboutUsUseCase _getAboutUsUseCase;
  final GetHelpUseCase _getHelpData;
  final GetTelegramLinkUseCase _getTelegramLinkUseCase;

  AboutUsBloc(this._getHelpData, this._getAboutUsUseCase, this._getTelegramLinkUseCase) : super(const AboutUsState()) {
    on<GetHelpEvent>((event, emit) async {
      emit(state.copyWith(getHelpStatus: FormzSubmissionStatus.inProgress));

      final result = await _getHelpData.call(NoParams());
      if (result.isRight) {
        emit(state.copyWith(getHelpStatus: FormzSubmissionStatus.success, help: result.right));
      } else {
        emit(state.copyWith(getHelpStatus: FormzSubmissionStatus.failure));
      }
    });
    on<GetAboutUsEvent>((event, emit) async {
      emit(state.copyWith(getAboutUsStatus: FormzSubmissionStatus.inProgress));

      final result = await _getAboutUsUseCase.call(NoParams());

      if (result.isRight) {
        emit(state.copyWith(getAboutUsStatus: FormzSubmissionStatus.success, aboutUs: result.right));
      } else {
        emit(state.copyWith(getAboutUsStatus: FormzSubmissionStatus.failure));
      }
    });
    on<GetTelegramLinkEvent>((event, emit) async {
      final result = await _getTelegramLinkUseCase.call(NoParams());

      if (result.isRight) {
        emit(state.copyWith(telegramLink: result.right));
      }
    });
  }
}
