import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/network/dio_settings.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/features/profile/domain/usecases/change_language_usecase.dart';
import 'package:i_watt_app/service_locator.dart';

part 'change_language_event.dart';

part 'change_language_state.dart';

class LanguageBloc extends Bloc<ChangeLanguageEvent, LanguageState> {
  final ChangeLanguageUseCase changeLanguageUseCase;

  LanguageBloc(this.changeLanguageUseCase)
      : super(
          LanguageState(
            currentLanguage: StorageRepository.getString(StorageKeys.currentLanguage),
          ),
        ) {
    on<ChangeLanguage>((event, emit) async {
      emit(state.copyWith(changeLanguageStatus: FormzSubmissionStatus.inProgress));
      await StorageRepository.putString(StorageKeys.currentLanguage, event.languageCode);
      serviceLocator<DioSettings>().setBaseOptions();
      await resetLocator();
      emit(state.copyWith(changeLanguageStatus: FormzSubmissionStatus.success,currentLanguage: event.languageCode));
      await changeLanguageUseCase(event.languageCode);
    });
  }
}
