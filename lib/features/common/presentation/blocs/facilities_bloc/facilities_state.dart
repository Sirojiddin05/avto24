part of 'facilities_bloc.dart';

class FacilitiesState extends Equatable {
  final List<IdNameEntity> facilities;
  final FormzSubmissionStatus getFacilitiesStatus;
  final String errorMessage;

  const FacilitiesState({
    this.facilities = const [],
    this.getFacilitiesStatus = FormzSubmissionStatus.initial,
    this.errorMessage = '',
  });

  FacilitiesState copyWith({
    List<IdNameEntity>? facilities,
    FormzSubmissionStatus? getFacilitiesStatus,
    String? errorMessage,
  }) {
    return FacilitiesState(
      facilities: facilities ?? this.facilities,
      getFacilitiesStatus: getFacilitiesStatus ?? this.getFacilitiesStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [
        facilities,
        getFacilitiesStatus,
        errorMessage,
      ];
}
