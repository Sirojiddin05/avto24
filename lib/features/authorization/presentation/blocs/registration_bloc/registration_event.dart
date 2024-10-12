part of 'registration_bloc.dart';

@immutable
abstract class RegistrationEvent {
  const RegistrationEvent();
}

class ChangeFirstName extends RegistrationEvent {
  final String fullName;

  const ChangeFirstName(this.fullName);
}

class ChangeLastName extends RegistrationEvent {
  final String lastName;

  const ChangeLastName(this.lastName);
}

class ChangeMiddleName extends RegistrationEvent {
  final String middleName;

  const ChangeMiddleName(this.middleName);
}

class ChangeGender extends RegistrationEvent {
  final Gender gender;
  const ChangeGender(this.gender);
}

class ChangeBirthDate extends RegistrationEvent {
  final DateTime birthDate;
  const ChangeBirthDate(this.birthDate);
}

class RegisterEvent extends RegistrationEvent {
  const RegisterEvent();
}
