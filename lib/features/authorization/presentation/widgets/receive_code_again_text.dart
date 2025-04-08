import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/sign_in_with_telegram_bloc/sign_in_with_telegram_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ReceiveCodeAgainText extends StatelessWidget {
  const ReceiveCodeAgainText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInWithTelegramBloc, SignInWithTelegramState>(
      listenWhen: (o, n) => o.resendBotLinkStratus != n.resendBotLinkStratus,
      listener: (ctx, state) {
        if (state.resendBotLinkStratus.isSuccess) {
          launchUrlString(state.telegramBotLink);
        } else if (state.resendBotLinkStratus.isFailure) {
          context.showPopUp(
            context,
            PopUpStatus.failure,
            // bloc sen 2 key in 1 value
            message: context.watch<LanguageBloc>().getSplitErrorMessage(state.resendBotLinkErrorMessage),
          );
        }
      },
      buildWhen: (o, n) {
        final linkChanged = o.telegramBotLink != n.telegramBotLink;
        final statusChanged = o.resendBotLinkStratus != n.resendBotLinkStratus;
        return linkChanged || statusChanged;
      },
      builder: (context, state) {
        return WCustomTappableButton(
          onTap: () {
            context.read<SignInWithTelegramBloc>().add(ResendTelegramBotLinkEvent());
          },
          borderRadius: BorderRadius.circular(8),
          rippleColor: AppColors.eastBay.withAlpha(50),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.blueBayoux.withOpacity(0.1),
              border: Border.all(color: AppColors.eastBay, width: 0.5),
            ),
            child: state.resendBotLinkStratus.isInProgress
                ? const CupertinoActivityIndicator(color: AppColors.blueBayoux)
                : Text(
                    context.localize(NavigatorLocaleKeys.receive_code_again),
                    style: context.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.eastBay),
                  ),
          ),
        );
      },
    );
  }
}
