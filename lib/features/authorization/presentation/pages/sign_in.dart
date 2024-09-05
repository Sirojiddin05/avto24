import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/authentication_status.dart';
import 'package:i_watt_app/core/util/enums/pop_up_status.dart';
import 'package:i_watt_app/core/util/enums/social_auth_enum.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/authorization/data/repositories_impl/sign_in_repository_impl.dart';
import 'package:i_watt_app/features/authorization/domain/usecases/get_telegram_bot_link_usecase.dart';
import 'package:i_watt_app/features/authorization/domain/usecases/login_with_phone_number_usecase.dart';
import 'package:i_watt_app/features/authorization/domain/usecases/login_with_qr_usecase.dart';
import 'package:i_watt_app/features/authorization/domain/usecases/login_with_telegram.dart';
import 'package:i_watt_app/features/authorization/domain/usecases/verify_phone_number_usecase.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/sign_in_with_phone_number_bloc/sign_in_with_phone_number_bloc.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/sign_in_with_qr_bloc/sign_in_with_qr_bloc.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/sign_in_with_telegram_bloc/sign_in_with_telegram_bloc.dart';
import 'package:i_watt_app/features/authorization/presentation/pages/phone_number_verification_page.dart';
import 'package:i_watt_app/features/authorization/presentation/pages/login_with_qr.dart';
import 'package:i_watt_app/features/authorization/presentation/pages/telegram_user_verification_page.dart';
import 'package:i_watt_app/features/authorization/presentation/widgets/social_auth_widget.dart';
import 'package:i_watt_app/features/common/presentation/widgets/base_auth_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/common_loader_dialog.dart';
import 'package:i_watt_app/features/common/presentation/widgets/phone_text_field.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:i_watt_app/service_locator.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  late final TextEditingController phoneController;
  late final ValueNotifier<bool> phoneFieldHasError;
  late final SignInWithPhoneNumberBloc signInWithPhoneNumberBloc;
  late final SignInWithQrBloc signInWithQrBloc;
  late final SignInWithTelegramBloc signInWithTelegramBloc;

  @override
  void initState() {
    super.initState();
    signInWithPhoneNumberBloc = SignInWithPhoneNumberBloc(
      signInUseCase: LoginWithPhoneNumberUseCase(
        serviceLocator<SignInRepositoryImpl>(),
      ),
      verifyCodeUseCase: VerifyPhoneNumberUseCase(
        serviceLocator<SignInRepositoryImpl>(),
      ),
    );
    signInWithQrBloc = SignInWithQrBloc(
      LoginWithQrUseCase(serviceLocator<SignInRepositoryImpl>()),
    );
    signInWithTelegramBloc = SignInWithTelegramBloc(
      getTelegramBotLinkUseCase: GetTelegramBotLinkUseCase(
        serviceLocator<SignInRepositoryImpl>(),
      ),
      loginWithTelegramUseCase: LoginWithTelegramUseCase(
        serviceLocator<SignInRepositoryImpl>(),
      ),
    )..add(GetTelegramBotLinkEvent());
    phoneController = TextEditingController();
    phoneFieldHasError = ValueNotifier<bool>(false);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SignInWithPhoneNumberBloc>.value(
          value: signInWithPhoneNumberBloc,
        ),
        BlocProvider<SignInWithQrBloc>.value(
          value: signInWithQrBloc,
        ),
        BlocProvider<SignInWithTelegramBloc>.value(
          value: signInWithTelegramBloc,
        ),
      ],
      child: BaseAuthWrapper(
        title: LocaleKeys.authorization.tr(),
        subtitle: LocaleKeys.you_need_input_phone_number_for_login.tr(),
        bodyWidgets: [
          const SizedBox(height: 32),
          BlocListener<SignInWithPhoneNumberBloc, SignInWithPhoneNumberState>(
            listenWhen: (o, n) => o.signInStatus != n.signInStatus,
            listener: (context, state) {
              if (state.signInStatus.isFailure) {
                phoneFieldHasError.value = state.signInStatus.isFailure;
              }
            },
            child: ValueListenableBuilder<bool>(
              valueListenable: phoneFieldHasError,
              builder: (context, hasError, child) {
                return PhoneTextField(
                  controller: phoneController,
                  onChanged: (value) {
                    if (phoneFieldHasError.value) {
                      phoneFieldHasError.value = false;
                    }
                    signInWithPhoneNumberBloc.add(ChangePhone(phone: value));
                  },
                  onSubmitted: (value) {
                    signInWithPhoneNumberBloc.add(SignIn());
                  },
                  hasError: hasError,
                );
              },
            ),
          ),
        ],
        bottomWidgets: [
          Align(
            alignment: Alignment.center,
            child: BlocBuilder<SignInWithTelegramBloc, SignInWithTelegramState>(
              builder: (context, state) {
                return SocialAuthWidget(
                  socialAuthType: SocialAuthType.values[0],
                  onTap: () async {
                    await launchUrlString(state.telegramBotLink, mode: LaunchMode.externalApplication);
                    Navigator.push(
                      context,
                      MaterialWithModalsPageRoute(
                        builder: (ctx) => BlocProvider<SignInWithTelegramBloc>.value(
                          value: signInWithTelegramBloc,
                          child: const TelegramUserVerificationPage(),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          // const SizedBox(height: 16),
          // Align(
          //   alignment: Alignment.center,
          //   child: SocialAuthWidget(
          //     socialAuthType: SocialAuthType.values[1],
          //     onTap: () {},
          //   ),
          // ),
          const SizedBox(height: 12),
          BlocListener<SignInWithQrBloc, SignInWithQrState>(
            listenWhen: (o, n) {
              final statusChanged = o.signInStatus != n.signInStatus;
              final messageChanged = o.signInErrorMessage != n.signInErrorMessage;
              return statusChanged || messageChanged;
            },
            listener: (context, state) {
              if (state.signInStatus.isInProgress) {
                showCommonLoaderDialog(context);
              } else if (state.signInStatus.isSuccess) {
                context.read<AuthenticationBloc>().add(
                      AuthenticationStatusChanged(
                        authenticationStatus: AuthenticationStatus.authenticated,
                        isRebuild: false,
                      ),
                    );
                Navigator.of(context)
                  ..pop()
                  ..pop();
              } else if (state.signInStatus.isFailure) {
                Navigator.pop(context);
                context.showPopUp(
                  context,
                  PopUpStatus.failure,
                  message: state.signInErrorMessage,
                );
              }
            },
            child: WButton(
              color: context.themedColors.solitudeToSolitudeO4,
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(AppIcons.qrIcon),
                  const SizedBox(width: 6),
                  Text(
                    LocaleKeys.authorization_through_qr.tr(),
                    style: context.textTheme.bodySmall,
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialWithModalsPageRoute(
                    builder: (ctx) => const LoginWithQr(),
                  ),
                ).then((value) {
                  if (value == null || value is! String || value.isEmpty || !value.contains('refresh ')) {
                    return;
                  }
                  final token = value.replaceAll('refresh ', '');
                  signInWithQrBloc.add(SignInWithQr(token: token));
                });
              },
            ),
          ),
          BlocConsumer<SignInWithPhoneNumberBloc, SignInWithPhoneNumberState>(
            listenWhen: (o, n) {
              final isStatusChanged = o.signInStatus != n.signInStatus;
              final isErrorMessageChanged = o.signInErrorMessage != n.signInErrorMessage;
              return isStatusChanged || isErrorMessageChanged;
            },
            listener: (context, state) {
              if (state.signInStatus.isFailure) {
                context.showPopUp(
                  context,
                  PopUpStatus.failure,
                  message: state.signInErrorMessage,
                );
              } else if (state.signInStatus.isSuccess) {
                Navigator.push(
                  context,
                  MaterialWithModalsPageRoute(
                    builder: (ctx) => BlocProvider<SignInWithPhoneNumberBloc>.value(
                      value: signInWithPhoneNumberBloc,
                      child: const CodeVerificationPage(),
                    ),
                  ),
                ).then((value) => signInWithPhoneNumberBloc.add(const ChangeOTP(otp: '')));
              }
            },
            buildWhen: (o, n) {
              final isPhoneChanged = o.tempPhone.length != n.tempPhone.length;
              final isStatusChanged = o.signInStatus != n.signInStatus;
              return isPhoneChanged || isStatusChanged;
            },
            builder: (context, state) {
              return WButton(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                text: LocaleKeys.resume.tr(),
                isLoading: state.signInStatus.isInProgress,
                isDisabled: state.tempPhone.length < 12,
                onTap: () => signInWithPhoneNumberBloc.add(SignIn()),
              );
            },
          ),
        ],
      ),
    );
  }
}
