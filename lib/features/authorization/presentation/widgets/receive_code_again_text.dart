import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/sign_in_with_telegram_bloc/sign_in_with_telegram_bloc.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/sign_in_with_telegram_bloc/sign_in_with_telegram_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ReceiveCodeAgainText extends StatelessWidget {
  const ReceiveCodeAgainText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignInWithTelegramBloc, SignInWithTelegramState>(
      buildWhen: (o, n) => o.telegramBotLink != n.telegramBotLink,
      builder: (context, state) {
        return WCustomTappableButton(
          onTap: () {
            launchUrlString(state.telegramBotLink);
          },
          borderRadius: BorderRadius.circular(8),
          rippleColor: AppColors.blueBayoux.withAlpha(50),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.blueBayoux.withOpacity(0.1),
              border: Border.all(color: AppColors.blueBayoux, width: 0.5),
            ),
            child: Text(
              LocaleKeys.receive_code_again.tr(),
              style: context.textTheme.titleSmall?.copyWith(fontSize: 13),
            ),
          ),
        );
      },
    );
  }
}
