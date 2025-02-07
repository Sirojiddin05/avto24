import 'dart:io';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:bloc/bloc.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/enums/gender.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/entities/register_params_entity.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/register_usecase.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

part 'registration_event.dart';

part 'registration_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  final RegisterUseCase registerUseCase;

  RegistrationBloc({required this.registerUseCase}) : super(const RegistrationState()) {
    on<ChangeFirstName>(_onChangeFullName);
    on<ChangeLastName>(_onChangeLastName);
    on<ChangeMiddleName>(_onChangeMiddleName);
    on<ChangeGender>(_onChangeGender);
    on<ChangeBirthDate>(_onChangeBirthDate);
    on<RegisterEvent>(_onRegister);
  }

  void _onChangeFullName(ChangeFirstName event, Emitter<RegistrationState> emit) {
    emit(state.copyWith(firstName: event.fullName));
  }

  void _onChangeLastName(ChangeLastName event, Emitter<RegistrationState> emit) {
    emit(state.copyWith(lastName: event.lastName));
  }

  void _onChangeMiddleName(ChangeMiddleName event, Emitter<RegistrationState> emit) {
    emit(state.copyWith(middleName: event.middleName));
  }

  void _onChangeGender(ChangeGender event, Emitter<RegistrationState> emit) {
    emit(state.copyWith(gender: event.gender));
  }

  void _onChangeBirthDate(ChangeBirthDate event, Emitter<RegistrationState> emit) {
    emit(state.copyWith(birthDate: event.birthDate));
  }

  void _onRegister(RegisterEvent event, Emitter<RegistrationState> emit) async {
    emit(state.copyWith(registerStatus: FormzSubmissionStatus.inProgress));
    print('_onRegister ');
    final result = await registerUseCase.call(
      RegisterParams(
        firstName: state.firstName,
        lastName: state.lastName,
        middleName: state.middleName,
      ),
    );
    if (result.isRight) {
      emit(state.copyWith(registerStatus: FormzSubmissionStatus.success));
    } else {
      emit(
        state.copyWith(
          registerStatus: FormzSubmissionStatus.failure,
          errorMessage: '${NavigatorLocaleKeys.did_not_manage_to_do_your_request.tr()}\n${NavigatorLocaleKeys.try_again.tr()}',
        ),
      );
    }
  }
}
