import 'dart:io';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/bloc/charging_process_bloc/charging_process_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/chargings_screen.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/car_on_map_bloc/car_on_map_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/notification_bloc/notification_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/pages/notifications_page.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/blocs/instructions_bloc/instructions_bloc.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/version_features_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/pages/about_us.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/pages/settings_page.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/action_row_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/balance_message.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/help_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/my_cards_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/user_data_container.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/white_wrapper_container.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:vibration/vibration.dart';

class AuthedUserProfileBody extends StatefulWidget {
  final ScrollController controller;

  const AuthedUserProfileBody({super.key, required this.controller});

  @override
  State<AuthedUserProfileBody> createState() => _AuthedUserProfileBodyState();
}

class _AuthedUserProfileBodyState extends State<AuthedUserProfileBody> {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator.adaptive(
      onRefresh: () async {
        if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
          Vibration.vibrate(amplitude: 32, duration: 40);
        } else if (Platform.isIOS) {
          HapticFeedback.lightImpact();
        }
        context.read<ProfileBloc>().add(GetUserData());
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          const UserDataContainer(),
          const BalanceMessage(),
          const SizedBox(height: 16),
          WhiteWrapperContainer(
            child: Column(
              children: [
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.charge),
                  icon: AppIcons.chargings,
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                  onTap: () => Navigator.of(context, rootNavigator: true).push(
                    MaterialWithModalsPageRoute(
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<ChargingProcessBloc>()),
                          BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
                        ],
                        child: Theme(data: context.theme, child: const ChargingProcessesScreen()),
                      ),
                    ),
                  ),
                ),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: context.theme.dividerColor,
                  indent: 48,
                ),
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.add_station),
                  icon: AppIcons.addStation,
                  onTap: () {
                    launchUrlString(
                      context.read<AboutUsBloc>().state.help.helpAddStationTelegramLink,
                      mode: LaunchMode.externalApplication,
                    );
                  },
                ),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: context.theme.dividerColor,
                  indent: 48,
                ),
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.my_cards),
                  icon: AppIcons.cardBlue,
                  onTap: () {
                    showMyCardsSheet(context);
                  },
                ),
                Divider(height: 1, thickness: 1, color: context.theme.dividerColor, indent: 48),
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.settings),
                  icon: AppIcons.settings,
                  onTap: () => Navigator.of(context, rootNavigator: true).push(
                    MaterialWithModalsPageRoute(
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: BlocProvider.of<ProfileBloc>(context)),
                          BlocProvider.value(value: context.read<AuthenticationBloc>()),
                          BlocProvider.value(value: context.read<CarOnMapBloc>()),
                        ],
                        child: Theme(data: context.theme, child: const SettingsPage()),
                      ),
                    ),
                  ),
                ),
                Divider(height: 1, thickness: 1, color: context.theme.dividerColor, indent: 48),
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.notifications),
                  icon: AppIcons.notificationsBlue,
                  onTap: () => Navigator.of(context, rootNavigator: true).push(
                    MaterialWithModalsPageRoute(
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<NotificationBloc>()),
                          BlocProvider.value(value: context.read<ProfileBloc>()),
                        ],
                        child: Theme(data: context.theme, child: const NotificationsPage()),
                      ),
                    ),
                  ),
                  actions: [
                    BlocBuilder<ProfileBloc, ProfileState>(
                      buildWhen: (o, n) => o.user.notificationCount != n.user.notificationCount,
                      builder: (ctx, state) {
                        final user = state.user;
                        final unreadNotificationCount = user.notificationCount;
                        if (unreadNotificationCount > 0) {
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.amaranth,
                            ),
                            child: Text("$unreadNotificationCount", style: context.textTheme.labelMedium),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ],
                ),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: context.theme.dividerColor,
                  indent: 48,
                ),
                IconTextButton(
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
                        ],
                        child: BlocBuilder<InstructionsBloc, InstructionsState>(
                          builder: (context, state) {
                            return VersionFeaturesSheet(list: state.instructions);
                          },
                        ),
                      ),
                    );
                  },
                  icon: AppIcons.doc,
                ),
                Divider(height: 1, thickness: 1, color: context.theme.dividerColor, indent: 48),
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.help),
                  icon: AppIcons.help,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      useRootNavigator: true,
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<AboutUsBloc>()),
                        ],
                        child: const HelpSheet(),
                      ),
                    );
                  },
                ),
                Divider(height: 1, thickness: 1, color: context.theme.dividerColor, indent: 48),
                IconTextButton(
                  title: context.localize(NavigatorLocaleKeys.about_us),
                  icon: AppIcons.aboutUs,
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                  borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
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
                          providers: [
                            BlocProvider.value(value: context.read<AboutUsBloc>()),
                            BlocProvider.value(value: context.read<LanguageBloc>())
                          ],
                          child: Theme(data: context.theme, child: const AboutUsPage()),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
