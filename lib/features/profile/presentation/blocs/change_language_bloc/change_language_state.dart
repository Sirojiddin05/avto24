part of 'change_language_bloc.dart';

class LanguageState extends Equatable {
  const LanguageState({
    this.changeLanguageStatus = FormzSubmissionStatus.initial,
    required this.currentLanguage,
  });

  final FormzSubmissionStatus changeLanguageStatus;
  final String currentLanguage;

  LanguageState copyWith({
    FormzSubmissionStatus? changeLanguageStatus,
    String? currentLanguage,
  }) {
    return LanguageState(
      changeLanguageStatus: changeLanguageStatus ?? this.changeLanguageStatus,
      currentLanguage: currentLanguage ?? this.currentLanguage,
    );
  }

  @override
  List<Object> get props => [
        changeLanguageStatus,
        currentLanguage,
      ];
}
