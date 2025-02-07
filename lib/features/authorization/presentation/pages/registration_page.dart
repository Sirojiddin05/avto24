import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/authentication_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/text_formatters/formatter.dart';
import 'package:avto_24_navigator_package/features/authorization/data/repositories_impl/sign_in_repository_impl.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/register_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/registration_bloc/registration_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/base_auth_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController middleNameController;
  late final RegistrationBloc registrationBloc;

  @override
  void initState() {
    super.initState();
    registrationBloc = RegistrationBloc(
      registerUseCase: RegisterUseCase(
        navigatorServiceLocator<SignInRepositoryImpl>(),
      ),
    );
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    middleNameController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegistrationBloc>.value(
      value: registrationBloc,
      child: PopScope(
        canPop: false,
        child: BaseAuthWrapper(
          hasBackButton: false,
          icon: AppIcons.signIn,
          // title: NavigatorLocaleKeys.registration.tr(),
          // subtitle: LocaleKeys.input_necessary_fields.tr(),
          title: context.localize(NavigatorLocaleKeys.registration),
          subtitle: context.localize(NavigatorLocaleKeys.input_necessary_fields),
          bodyWidgets: [
            const SizedBox(height: 32),
            DefaultTextField(
              title: '${context.localize(NavigatorLocaleKeys.first_name)} *',
              controller: firstNameController,
              inputFormatters: [
                Formatters.onlyLetters,
              ],
              keyboardType: TextInputType.text,
              onChanged: (val) => registrationBloc.add(ChangeFirstName(val)),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 20),
            DefaultTextField(
              title: '${context.localize(NavigatorLocaleKeys.last_name)} *',
              controller: lastNameController,
              inputFormatters: [
                Formatters.onlyLetters,
              ],
              keyboardType: TextInputType.text,
              onChanged: (val) => registrationBloc.add(ChangeLastName(val)),
              textInputAction: TextInputAction.go,
            ),
            // const SizedBox(height: 20),
            // DefaultTextField(
            //   title: '${LocaleKeys.middle_name.tr()} *',
            //   controller: middleNameController,
            //   inputFormatters: [
            //     Formatters.onlyLetters,
            //   ],
            //   keyboardType: TextInputType.name,
            //   onChanged: (val) => registrationBloc.add(ChangeMiddleName(val)),
            // ),
          ],
          bottomWidgets: [
            BlocConsumer<RegistrationBloc, RegistrationState>(
              listenWhen: (o, n) => o.registerStatus != n.registerStatus,
              listener: (BuildContext context, RegistrationState state) {
                if (state.registerStatus.isSuccess) {
                  context.read<AuthenticationBloc>().add(AuthenticationStatusChanged(
                      authenticationStatus: AuthenticationStatus.authenticated, isRebuild: false));
                  Navigator.of(context)
                    ..pop()..pop()..pop();
                }
                if (state.registerStatus.isFailure) {
                  context.showPopUp(
                    context,
                    PopUpStatus.failure,
                    message: state.errorMessage,
                  );
                }
              },
              builder: (context, state) {
                return WButton(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  // text: LocaleKeys.resume.tr(),
                  text: context.localize(NavigatorLocaleKeys.resume),
                  isLoading: state.registerStatus.isInProgress,
                  isDisabled: state.isButtonDisabled(),
                  onTap: () => registrationBloc.add(const RegisterEvent()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
