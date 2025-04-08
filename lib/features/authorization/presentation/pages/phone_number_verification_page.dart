import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/authentication_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/sign_in_with_phone_number_bloc/sign_in_with_phone_number_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/pages/registration_page.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/widgets/blocked_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/base_auth_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/phone_edit_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/pin_code_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/resend_otp_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:otp_autofill/otp_autofill.dart';

class CodeVerificationPage extends StatefulWidget {
  const CodeVerificationPage({super.key});

  @override
  State<CodeVerificationPage> createState() => _CodeVerificationPageState();
}

class _CodeVerificationPageState extends State<CodeVerificationPage> {
  late final OTPTextEditController pinCodeController;
  late final ValueNotifier<bool> pinCodeError;
  late final FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    pinCodeController = OTPTextEditController(
        codeLength: 6,
        onCodeReceive: (code) => print('Your Application receive code - $code'),
        otpInteractor: OTPInteractor(),
        onTimeOutException: () {
          pinCodeController.startListenUserConsent(
            (code) {
              final exp = RegExp(r'(\d{6})');
              return exp.stringMatch(code ?? '') ?? '';
            },
          );
        },
        errorHandler: (exception) {
          print("#EEE $exception");
        })
      ..startListenUserConsent(
        (code) {
          final exp = RegExp(r'(\d{6})');
          return exp.stringMatch(code ?? '') ?? '';
        },
      );
    pinCodeError = ValueNotifier<bool>(false);
    focusNode = FocusNode()..requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: BaseAuthWrapper(
        icon: AppIcons.shieldAlt,
        // title: LocaleKeys.verification_code.tr(),
        title: context.localize(NavigatorLocaleKeys.verification_code),
        bodyWidgets: [
          const SizedBox(height: 20),
          Text(
            // LocaleKeys.we_send_otp_to_your_phone.tr(),
            context.localize(NavigatorLocaleKeys.we_send_otp_to_your_phone),
            style: context.textTheme.headlineSmall?.copyWith(color: AppColors.eastBay),
          ),
          const SizedBox(height: 6),
          BlocBuilder<SignInWithPhoneNumberBloc, SignInWithPhoneNumberState>(
            buildWhen: (o, n) => o.verifiedPhone != n.verifiedPhone,
            builder: (context, state) {
              return PhoneEditContainer(
                phone: state.verifiedPhone,
                hasEdit: true,
                margin: const EdgeInsets.only(right: 14),
              );
            },
          ),
          const SizedBox(height: 12),
          FittedBox(
            child: SizedBox(
              height: 66,
              width: context.sizeOf.width,
              child: BlocListener<SignInWithPhoneNumberBloc, SignInWithPhoneNumberState>(
                listenWhen: (o, n) => o.verifyCodeStatus != n.verifyCodeStatus,
                listener: (context, state) {
                  if (state.verifyCodeStatus.isFailure) {
                    pinCodeError.value = true;
                  }
                },
                child: ValueListenableBuilder<bool>(
                  valueListenable: pinCodeError,
                  builder: (context, hasError, child) {
                    return WPinCodeTextField(
                      hasError: hasError,
                      pinCodeController: pinCodeController,
                      focusNode: focusNode,
                      onChanged: (val) {
                        if (pinCodeError.value) {
                          pinCodeError.value = false;
                        }
                        context.read<SignInWithPhoneNumberBloc>().add(ChangeOTP(otp: pinCodeController.text));
                        if (val.length == 6) {
                          context.read<SignInWithPhoneNumberBloc>().add(const VerifyPhoneNumber());
                        }
                      },
                    );
                  },
                ),
              ),
            ),
          ),
          SizedBox(
            height: 26,
            child: BlocConsumer<SignInWithPhoneNumberBloc, SignInWithPhoneNumberState>(
              listenWhen: (o, n) {
                final isResendCodeStatusChanged = o.resendCodeStatus != n.resendCodeStatus;
                return isResendCodeStatusChanged;
              },
              listener: (ctx, state) {
                if (state.resendCodeStatus.isFailure) {
                  context.showPopUp(
                    context,
                    PopUpStatus.failure,
                    message: state.resendCodeErrorMessage,
                  );
                }
              },
              buildWhen: (o, n) {
                final isCodeAvailableTimeChanged = o.codeAvailableTime != n.codeAvailableTime;
                final isResendCodeStatusChanged = o.resendCodeStatus != n.resendCodeStatus;
                return isCodeAvailableTimeChanged || isResendCodeStatusChanged;
              },
              builder: (ctx, state) {
                return ResendOtpWidget(
                  leftSeconds: state.codeAvailableTime,
                  isResendStatusInProgress: state.resendCodeStatus.isInProgress,
                  onResend: () {
                    context.read<SignInWithPhoneNumberBloc>().add(ResendCode());
                  },
                );
              },
            ),
          ),
        ],
        bottomWidgets: [
          BlocConsumer<SignInWithPhoneNumberBloc, SignInWithPhoneNumberState>(
            listenWhen: (o, n) {
              final isStatusChanged = o.verifyCodeStatus != n.verifyCodeStatus;
              final isErrorMessageChanged = o.verifyCodeErrorMessage != n.verifyCodeErrorMessage;
              return isStatusChanged || isErrorMessageChanged;
            },
            listener: (context, state) {
              if (state.verifyCodeStatus.isFailure) {
                context.showPopUp(
                  context,
                  PopUpStatus.failure,
                  message: state.verifyCodeErrorMessage,
                );
                if (state.isUserBlocked) {
                  showModalBottomSheet(
                    context: context,
                    enableDrag: false,
                    isDismissible: false,
                    backgroundColor: Colors.transparent,
                    builder: (ctx) {
                      return const BlockedSheet();
                    },
                  );
                }
              } else if (state.verifyCodeStatus.isSuccess) {
                if (state.isNewUser) {
                  Navigator.push(
                    context,
                    MaterialWithModalsPageRoute(
                      builder: (ctx) => const RegistrationPage(),
                    ),
                  );
                } else {
                  context.read<AuthenticationBloc>().add(
                      AuthenticationStatusChanged(authenticationStatus: AuthenticationStatus.authenticated, isRebuild: false));
                  Navigator.of(context)
                    ..pop()
                    ..pop();
                }
              }
            },
            buildWhen: (o, n) {
              final isOtpChanged = o.otp.length != n.otp.length;
              final isStatusChanged = o.verifyCodeStatus != n.verifyCodeStatus;
              return isOtpChanged || isStatusChanged;
            },
            builder: (context, state) {
              return WButton(
                key: UniqueKey(),
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                // text: LocaleKeys.resume.tr(),
                text: context.localize(NavigatorLocaleKeys.resume),
                isLoading: state.verifyCodeStatus.isInProgress,
                isDisabled: state.otp.length < 6,
                onTap: () => context.read<SignInWithPhoneNumberBloc>().add(const VerifyPhoneNumber()),
              );
            },
          ),
        ],
      ),
    );
  }
}
