import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/pages/sign_in.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/white_wrapper_container.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class LoginToSystemContainer extends StatelessWidget {
  const LoginToSystemContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return WhiteWrapperContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(AppIcons.loginToSystem),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.localize(NavigatorLocaleKeys.login_to_system),
                      style: context.theme.textTheme.headlineLarge?.copyWith(
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.localize(NavigatorLocaleKeys.you_are_not_authorized),
                      style: context.theme.textTheme.titleMedium?.copyWith(color: AppColors.amaranth),
                    ),
                  ],
                ),
              )
            ],
          ),
          WButton(
            onTap: () {
              context.read<AuthenticationBloc>().add(CallLoginEvent());
              // Navigator.of(context, rootNavigator: true).push(
              //   MaterialWithModalsPageRoute(builder: (ctx) {
              //     return MultiBlocProvider(
              //       providers: [
              //         BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
              //         BlocProvider.value(value: context.read<AuthenticationBloc>()),
              //       ],
              //       child: Theme(data: context.theme, child: const SignInPage()),
              //     );
              //   }),
              // );
            },
            height: 40,
            margin: const EdgeInsets.only(top: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  context.localize(NavigatorLocaleKeys.login),
                  style: context.textTheme.bodySmall!.copyWith(
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(width: 4),
                SvgPicture.asset(AppIcons.loginIcon)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
