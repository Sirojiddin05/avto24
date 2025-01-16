import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/network/dio_settings.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/profile/domain/usecases/change_language_usecase.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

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
      navigatorServiceLocator<DioSettings>().setBaseOptions();
      await resetLocator();
      emit(state.copyWith(changeLanguageStatus: FormzSubmissionStatus.success, currentLanguage: event.languageCode));
      await changeLanguageUseCase(event.languageCode);
    });
  }
}
