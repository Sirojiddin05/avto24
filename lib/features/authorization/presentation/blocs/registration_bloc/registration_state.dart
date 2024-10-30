part of 'registration_bloc.dart';

class RegistrationState extends Equatable {
  final String firstName;
  final String lastName;
  final String middleName;
  final DateTime? birthDate;
  final Gender gender;
  final FormzSubmissionStatus registerStatus;
  final String errorMessage;

  const RegistrationState({
    this.firstName = '',
    this.lastName = '',
    this.middleName = '',
    this.birthDate,
    this.gender = Gender.male,
    this.registerStatus = FormzSubmissionStatus.initial,
    this.errorMessage = '',
  });

  RegistrationState copyWith({
    String? firstName,
    String? lastName,
    String? middleName,
    DateTime? birthDate,
    Gender? gender,
    FormzSubmissionStatus? registerStatus,
    String? errorMessage,
  }) {
    return RegistrationState(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      middleName: middleName ?? this.middleName,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      registerStatus: registerStatus ?? this.registerStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool isButtonDisabled() {
    return firstName.isEmpty || lastName.isEmpty /*|| middleName.isEmpty*/;
  }

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        middleName,
        birthDate,
        gender,
        registerStatus,
        errorMessage,
      ];
}
