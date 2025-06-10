import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/auth_page_title.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/chevron_back_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';

class BaseAuthWrapper extends StatelessWidget {
  final List<Widget> bodyWidgets;
  final List<Widget> bottomWidgets;
  final String subtitle;
  final Widget? subtitleWidget;
  final String title;
  final String icon;
  final bool hasBackButton;
  final String package;

  const BaseAuthWrapper({
    required this.icon,
    required this.title,
    this.subtitle = '',
    required this.bodyWidgets,
    required this.bottomWidgets,
    this.subtitleWidget,
    this.hasBackButton = true,
    super.key,
    required this.package,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeSwitcherBloc, ThemeSwitcherState>(
      builder: (context, themeState) {
        return AnnotatedRegion(
          value: themeState.appTheme.isDark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark.copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: context.colorScheme.background,
          ),
          child: WKeyboardDismisser(
            child: Scaffold(
              backgroundColor: context.colorScheme.background,
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: context.padding.top),
                  if (hasBackButton) ...{
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: ChevronBackButton(),
                    )
                  } else
                    ...{
                      const SizedBox(height: 60)
                    },
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.fromLTRB(0, 36, 0, 16),
                            padding: const EdgeInsets.all(17),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.white.withOpacity(0.4),
                                width: 1.5,
                              ),
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topRight,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0xFF7EB5FC),
                                  Color(0xFF006EFC),
                                ],
                              ),
                            ),
                            child: SvgPicture.asset(icon, package: package),
                          ),
                          AuthPageTitle(title: title),
                          if (subtitleWidget != null) ...{
                            const SizedBox(height: 8),
                            subtitleWidget!,
                          },
                          ...bodyWidgets
                        ],
                      ),
                    ),
                  ),
                  ...bottomWidgets,
                  SizedBox(height: context.padding.bottom)
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
