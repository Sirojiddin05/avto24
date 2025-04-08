import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:highlight_text/highlight_text.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/authentication_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/sign_in_with_telegram_bloc/sign_in_with_telegram_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/pages/registration_page.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/widgets/blocked_sheet.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/widgets/receive_code_again_text.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/base_auth_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/pin_code_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class TelegramUserVerificationPage extends StatefulWidget {
  const TelegramUserVerificationPage({super.key});

  @override
  State<TelegramUserVerificationPage> createState() => _TelegramUserVerificationPageState();
}

class _TelegramUserVerificationPageState extends State<TelegramUserVerificationPage> {
  late final TextEditingController pinCodeController;
  late final ValueNotifier<bool> pinCodeError;
  late final FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    pinCodeController = TextEditingController();
    pinCodeError = ValueNotifier<bool>(false);
    focusNode = FocusNode()..requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return BaseAuthWrapper(
      icon: AppIcons.signIn,
      title: context.localize(NavigatorLocaleKeys.verification_code),
      subtitleWidget: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 16, 0),
        child: TextHighlight(
          text: context.localize(NavigatorLocaleKeys.input_code_from_telegram),
          textAlign: TextAlign.end,
          textStyle: context.textTheme.titleSmall?.copyWith(color: AppColors.eastBay),
          words: {
            "Telegram": HighlightedWord(
              textStyle: context.textTheme.titleSmall!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                height: 1,
                letterSpacing: 0,
                color: AppColors.summerSky,
              ),
            ),
          },
        ),
      ),
      bodyWidgets: [
        // const SizedBox(height: 32),
        // Text(
        //   LocaleKeys.input_code.tr(),
        //   style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
        // ),
        const SizedBox(height: 8),
        BlocListener<SignInWithTelegramBloc, SignInWithTelegramState>(
          listenWhen: (o, n) => o.verifyUserStatus != n.verifyUserStatus,
          listener: (context, state) {
            if (state.verifyUserStatus.isFailure) {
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
                  context.read<SignInWithTelegramBloc>().add(ChangeCodeEvent(code: pinCodeController.text));
                  print('length is ${val.length}');
                  if (val.length == 6) {
                    context.read<SignInWithTelegramBloc>().add(const VerifyTelegramUserEvent());
                  }
                },
              );
            },
          ),
        ),
        const Align(
          alignment: Alignment.center,
          child: ReceiveCodeAgainText(),
        ),
      ],
      bottomWidgets: [
        BlocConsumer<SignInWithTelegramBloc, SignInWithTelegramState>(
          listenWhen: (o, n) {
            final isStatusChanged = o.verifyUserStatus != n.verifyUserStatus;
            final isErrorMessageChanged = o.verifyUserErrorMessage != n.verifyUserErrorMessage;
            return isStatusChanged || isErrorMessageChanged;
          },
          listener: (context, state) {
            if (state.verifyUserStatus.isFailure) {
              context.showPopUp(
                context,
                PopUpStatus.failure,
                message: state.verifyUserErrorMessage,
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
            } else if (state.verifyUserStatus.isSuccess) {
              if (state.isNewUser) {
                Navigator.push(
                  context,
                  MaterialWithModalsPageRoute(
                    builder: (ctx) => const RegistrationPage(),
                  ),
                );
              } else {
                context
                    .read<AuthenticationBloc>()
                    .add(AuthenticationStatusChanged(authenticationStatus: AuthenticationStatus.authenticated));
                Navigator.of(context)
                  ..pop()
                  ..pop();
              }
            }
          },
          buildWhen: (o, n) {
            final isOtpChanged = o.code.length != n.code.length;
            final isStatusChanged = o.verifyUserStatus != n.verifyUserStatus;
            return isOtpChanged || isStatusChanged;
          },
          builder: (context, state) {
            return WButton(
              key: UniqueKey(),
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              text: context.localize(NavigatorLocaleKeys.resume),
              isLoading: state.verifyUserStatus.isInProgress,
              isDisabled: state.code.length < 6,
              onTap: () => context.read<SignInWithTelegramBloc>().add(const VerifyTelegramUserEvent()),
            );
          },
        ),
      ],
    );
  }
}
