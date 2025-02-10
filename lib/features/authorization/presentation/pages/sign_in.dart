import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/social_auth_enum.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/data/repositories_impl/sign_in_repository_impl.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/get_telegram_bot_link_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/login_with_phone_number_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/login_with_telegram.dart';
import 'package:avto_24_navigator_package/features/authorization/domain/usecases/verify_phone_number_usecase.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/sign_in_with_phone_number_bloc/sign_in_with_phone_number_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/sign_in_with_telegram_bloc/sign_in_with_telegram_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/pages/phone_number_verification_page.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/pages/telegram_user_verification_page.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/widgets/social_auth_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/base_auth_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/phone_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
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
  late final SignInWithTelegramBloc signInWithTelegramBloc;
  late final FocusNode focusNode;
  late final ValueNotifier<bool> focusNodeNotifier;

  @override
  void initState() {
    super.initState();
    signInWithPhoneNumberBloc = SignInWithPhoneNumberBloc(
      signInUseCase: LoginWithPhoneNumberUseCase(
        navigatorServiceLocator<SignInRepositoryImpl>(),
      ),
      verifyCodeUseCase: VerifyPhoneNumberUseCase(
        navigatorServiceLocator<SignInRepositoryImpl>(),
      ),
    );
    signInWithTelegramBloc = SignInWithTelegramBloc(
      getTelegramBotLinkUseCase: GetTelegramBotLinkUseCase(
        navigatorServiceLocator<SignInRepositoryImpl>(),
      ),
      loginWithTelegramUseCase: LoginWithTelegramUseCase(
        navigatorServiceLocator<SignInRepositoryImpl>(),
      ),
    );
    phoneController = TextEditingController();
    phoneFieldHasError = ValueNotifier<bool>(false);
    focusNodeNotifier = ValueNotifier<bool>(false);
    focusNode = FocusNode()
      ..addListener(() {
        focusNodeNotifier.value = focusNode.hasFocus;
      });
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SignInWithPhoneNumberBloc>.value(value: signInWithPhoneNumberBloc),
          BlocProvider<SignInWithTelegramBloc>.value(value: signInWithTelegramBloc),
          BlocProvider<LanguageBloc>.value(value: context.read<LanguageBloc>()),
        ],
        child: BaseAuthWrapper(
          icon: AppIcons.signIn,
          title: context.localize(NavigatorLocaleKeys.authorization),
          subtitle: context.localize(NavigatorLocaleKeys.you_need_input_phone_number_for_login),
          bodyWidgets: [
            const SizedBox(height: 20),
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
                    focusNode: focusNode,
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
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<AuthenticationBloc>()),
                          BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
                          BlocProvider.value(value: context.read<LanguageBloc>()),
                          BlocProvider<SignInWithPhoneNumberBloc>.value(value: signInWithPhoneNumberBloc),
                        ],
                        child: Theme(
                          data: context.theme,
                          child: const CodeVerificationPage(),
                        ),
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
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  text: context.localize(NavigatorLocaleKeys.resume),
                  isLoading: state.signInStatus.isInProgress,
                  isDisabled: state.tempPhone.length < 12,
                  onTap: () => signInWithPhoneNumberBloc.add(SignIn()),
                );
              },
            ),
            ValueListenableBuilder(
              valueListenable: focusNodeNotifier,
              builder: (context, val, child) {
                return AnimatedCrossFade(
                  duration: const Duration(milliseconds: 200),
                  firstChild: Column(
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(
                              color: AppColors.solitude,
                              indent: 20,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                            child: Text(
                              context.localize(NavigatorLocaleKeys.or_sign_in_with),
                              style: context.textTheme.titleMedium?.copyWith(
                                color: AppColors.raven,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const Expanded(
                            child: Divider(
                              color: AppColors.solitude,
                              endIndent: 20,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: BlocConsumer<SignInWithTelegramBloc, SignInWithTelegramState>(
                                listenWhen: (o, n) => o.getTelegramBotLinkStatus != n.getTelegramBotLinkStatus,
                                listener: (ctx, state) async {
                                  if (state.getTelegramBotLinkStatus.isSuccess) {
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
                                  } else if (state.getTelegramBotLinkStatus.isFailure) {
                                    context.showPopUp(
                                      context,
                                      PopUpStatus.failure,
                                      // bloc send 2 key in 1 value
                                      message:
                                          context.read<LanguageBloc>().getSplitErrorMessage(state.getTelegramBotErrorMessage),
                                    );
                                  }
                                },
                                builder: (context, state) {
                                  return SocialAuthWidget(
                                    socialAuthType: SocialAuthType.values[0],
                                    onTap: () async {
                                      signInWithTelegramBloc.add(GetTelegramBotLinkEvent());
                                    },
                                    isLoading: state.getTelegramBotLinkStatus.isInProgress,
                                  );
                                },
                              ),
                            ),
                            // Expanded(
                            //   child: BlocListener<SignInWithQrBloc, SignInWithQrState>(
                            //     listenWhen: (o, n) {
                            //       final statusChanged = o.signInStatus != n.signInStatus;
                            //       final messageChanged = o.signInErrorMessage != n.signInErrorMessage;
                            //       return statusChanged || messageChanged;
                            //     },
                            //     listener: (context, state) {
                            //       if (state.signInStatus.isInProgress) {
                            //         showCommonLoaderDialog(context);
                            //       } else if (state.signInStatus.isSuccess) {
                            //         context.read<AuthenticationBloc>().add(
                            //               AuthenticationStatusChanged(
                            //                 authenticationStatus: AuthenticationStatus.authenticated,
                            //                 isRebuild: false,
                            //               ),
                            //             );
                            //         Navigator.of(context)
                            //           ..pop()
                            //           ..pop();
                            //       } else if (state.signInStatus.isFailure) {
                            //         Navigator.pop(context);
                            //         context.showPopUp(
                            //           context,
                            //           PopUpStatus.failure,
                            //           message: state.signInErrorMessage,
                            //         );
                            //       }
                            //     },
                            //     child: WButton(
                            //       color: context.themedColors.solitudeToSolitudeO4,
                            //       margin: const EdgeInsets.fromLTRB(8, 0, 0, 0),
                            //       rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
                            //       child: SvgPicture.asset(
                            //         AppIcons.qrIcon,
                            //         height: 28,
                            //         width: 28,
                            //       ),
                            //       onTap: () {
                            //         Navigator.push(
                            //           context,
                            //           MaterialWithModalsPageRoute(
                            //             builder: (ctx) => const LoginWithQr(),
                            //           ),
                            //         ).then((value) {
                            //           if (value == null || value is! String || value.isEmpty || !value.contains('refresh ')) {
                            //             return;
                            //           }
                            //           final token = value.replaceAll('refresh ', '');
                            //           signInWithQrBloc.add(SignInWithQr(token: token));
                            //         });
                            //       },
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  secondChild: const SizedBox(height: 16, width: double.infinity),
                  crossFadeState: val ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
