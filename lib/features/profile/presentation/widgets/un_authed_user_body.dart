import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/car_on_map_bloc/car_on_map_bloc.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/blocs/instructions_bloc/instructions_bloc.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/version_features_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/pages/about_us.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/pages/settings_page.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/action_row_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/help_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/login_to_system_container.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/white_wrapper_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class UnAuthedUserProfileBody extends StatefulWidget {
  final ScrollController controller;

  const UnAuthedUserProfileBody({super.key, required this.controller});

  @override
  State<UnAuthedUserProfileBody> createState() => _UnAuthedUserProfileBodyState();
}

class _UnAuthedUserProfileBodyState extends State<UnAuthedUserProfileBody> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const LoginToSystemContainer(),
          const SizedBox(height: 16),
          WhiteWrapperContainer(
            child: Column(
              children: [
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.settings),
                  icon: AppConstants.icons.settings,
                  package: AppConstants.packageImage,
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                  onTap: () => Navigator.of(context, rootNavigator: true).push(
                    MaterialWithModalsPageRoute(
                      builder: (ctx) => Theme(
                        data: context.theme,
                        child: MultiBlocProvider(
                          providers: [
                            BlocProvider.value(value: context.read<ProfileBloc>()),
                            BlocProvider.value(value: context.read<AuthenticationBloc>()),
                            BlocProvider.value(value: context.read<CarOnMapBloc>()),
                          ],
                          child: const SettingsPage(),
                        ),
                      ),
                    ),
                  ),
                ),
                Divider(height: 1, thickness: 1, color: context.theme.dividerColor, indent: 48),
                IconTextButton(
                  package: AppConstants.packageImage,
                  title: context.localize(NavigatorLocaleKeys.usage_instructions),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      useSafeArea: true,
                      isScrollControlled: true,
                      useRootNavigator: true,
                      backgroundColor: Colors.transparent,
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<InstructionsBloc>()),
                          BlocProvider.value(value: context.read<LanguageBloc>()),
                        ],
                        child: BlocBuilder<InstructionsBloc, InstructionsState>(
                          builder: (context, state) {
                            return VersionFeaturesSheet(list: state.instructions);
                          },
                        ),
                      ),
                    );
                  },
                  icon: AppConstants.icons.docBlue,
                ),
                Divider(height: 1, thickness: 1, color: context.theme.dividerColor, indent: 48),
                IconTextButton(
                  package: AppConstants.packageImage,
                  title: context.localize(NavigatorLocaleKeys.help),
                  icon: AppConstants.icons.help,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      useRootNavigator: true,
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<AboutUsBloc>()),
                          BlocProvider.value(value: context.read<LanguageBloc>()),
                        ],
                        child: const HelpSheet(),
                      ),
                    );
                  },
                ),
                Divider(height: 1, thickness: 1, color: context.theme.dividerColor, indent: 48),
                IconTextButton(
                  package: AppConstants.packageImage,
                  title: context.localize(NavigatorLocaleKeys.about_us),
                  icon: AppConstants.icons.aboutUs,
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                  actions: [
                    Text(
                      MyFunctions.getCurrentVersionSync(),
                      style: context.theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.taxBreak,
                        fontSize: 12,
                      ),
                    ),
                  ],
                  onTap: () {
                    Navigator.of(context, rootNavigator: true).push(
                      MaterialWithModalsPageRoute(
                        builder: (ctx) => MultiBlocProvider(
                          providers: [BlocProvider.value(value: context.read<AboutUsBloc>())],
                          child: Theme(data: context.theme, child: const AboutUsPage()),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: context.padding.bottom),
        ],
      ),
    );
  }
}
