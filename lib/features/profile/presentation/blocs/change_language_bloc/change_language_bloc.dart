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

  LanguageBloc(this.changeLanguageUseCase, Map<String, String> language)
      : super(
          LanguageState(
            language: language,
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

  String getSplitErrorMessage(String msg) {
    final keysList = msg.split(" ");
    final buffer = StringBuffer();

    for (final m in keysList) {
      buffer.write("${state.language[m] ?? ''} ");
    }

    return buffer.toString().trim(); // Removes the trailing space
  }

  // String getSplitErrorMessage(String msg) {
  //     return msg
  //         .split(" ")
  //         .map((word) => language[word] ?? word) // Agar tarjima topilmasa, asl so‘zni saqlaydi
  //         .join(" "); // Bo‘sh joy bilan birlashtiradi
  //   }

  String getHasDynamicValueText(String key, List<String> args) {
    String text = state.language[key] ?? key;

    for (int i = 0; i < args.length; i++) {
      text = text.replaceAll("{$i}", args[i]); // `{0}`, `{1}` ni almashtirish
    }

    for (final arg in args) {
      text = text.replaceFirst("{}", arg); // `{}` formatidagi joylarni almashtirish
    }

    return text;
  }
}
