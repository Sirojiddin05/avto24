part of 'static_page_bloc.dart';

class StaticPageState extends Equatable {
  final FormzSubmissionStatus status;
  final StaticPageDetailEntity staticPageDetailEntity;

  const StaticPageState({
    this.status = FormzSubmissionStatus.initial,
    this.staticPageDetailEntity = const StaticPageDetailEntity(),
  });

  @override
  List<Object?> get props => [status, staticPageDetailEntity];
  StaticPageState copyWith({
    FormzSubmissionStatus? status,
    StaticPageDetailEntity? staticPageDetailEntity,
  }) {
    return StaticPageState(
      status: status ?? this.status,
      staticPageDetailEntity:
          staticPageDetailEntity ?? this.staticPageDetailEntity,
    );
  }
}
