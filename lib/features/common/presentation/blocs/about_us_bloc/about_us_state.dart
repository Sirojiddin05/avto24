part of 'about_us_bloc.dart';

class AboutUsState extends Equatable {
  final FormzSubmissionStatus getAboutUsStatus;
  final FormzSubmissionStatus getHelpStatus;
  final AboutUsEntity aboutUs;
  final HelpEntity help;
  final String telegramLink;

  const AboutUsState({
    this.getHelpStatus = FormzSubmissionStatus.initial,
    this.getAboutUsStatus = FormzSubmissionStatus.initial,
    this.aboutUs = const AboutUsEntity(),
    this.help = const HelpEntity(),
    this.telegramLink = '',
  });

  AboutUsState copyWith({
    FormzSubmissionStatus? getHelpStatus,
    FormzSubmissionStatus? getAboutUsStatus,
    AboutUsEntity? aboutUs,
    HelpEntity? help,
    String? telegramLink,
  }) {
    return AboutUsState(
      getAboutUsStatus: getAboutUsStatus ?? this.getAboutUsStatus,
      getHelpStatus: getHelpStatus ?? this.getHelpStatus,
      aboutUs: aboutUs ?? this.aboutUs,
      help: help ?? this.help,
      telegramLink: telegramLink ?? this.telegramLink,
    );
  }

  @override
  List<Object> get props => [getHelpStatus, help, getAboutUsStatus, aboutUs, telegramLink];
}
