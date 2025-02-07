part of 'change_language_bloc.dart';

class LanguageState extends Equatable {
  const LanguageState({
    this.changeLanguageStatus = FormzSubmissionStatus.initial,
    required this.currentLanguage,
    required this.language,
  });

  final FormzSubmissionStatus changeLanguageStatus;
  final String currentLanguage;
  final Map<String, String> language;

  LanguageState copyWith({
    FormzSubmissionStatus? changeLanguageStatus,
    String? currentLanguage,
    Map<String, String>? language,
  }) {
    return LanguageState(
      language: language ?? this.language,
      changeLanguageStatus: changeLanguageStatus ?? this.changeLanguageStatus,
      currentLanguage: currentLanguage ?? this.currentLanguage,
    );
  }

  @override
  List<Object> get props => [changeLanguageStatus, currentLanguage, language];
}
