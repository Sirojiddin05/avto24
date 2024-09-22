import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/util/enums/language_enum.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charging_processes/presentation/bloc/charging_process_bloc/charging_process_bloc.dart';
import 'package:i_watt_app/features/navigation/presentation/widgets/nav_bar_badge.dart';
import 'package:i_watt_app/features/navigation/presentation/widgets/nav_bar_item.dart';
import 'package:i_watt_app/features/navigation/presentation/widgets/notif_badge.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';

class NavigationBarWidget extends StatelessWidget {
  final int index;
  final VoidCallback onTap;
  final int currentIndex;

  const NavigationBarWidget({super.key, required this.index, required this.onTap, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    if (index == 2) {
      return BlocBuilder<ChargingProcessBloc, ChargingProcessState>(
        builder: (ctx, state) {
          if (state.processes.isNotEmpty) {
            final processes = state.processes;
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onTap,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    NavBarItem(
                      navBar: AppConstants.navBarSections[index],
                      currentIndex: currentIndex,
                    ),
                    Positioned(
                      top: 2,
                      right: (context.sizeOf.width / 5) / 2.5,
                      child: NavBarBadge(
                        number: processes.length,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: NavBarItem(
                navBar: AppConstants.navBarSections[index],
                currentIndex: currentIndex,
              ),
            ),
          );
        },
      );
    }
    if (index == 3) {
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              final user = state.user;
              final unreadNotificationCount = user.notificationCount;
              return Stack(
                alignment: Alignment.center,
                children: [
                  NavBarItem(
                    navBar: AppConstants.navBarSections[index],
                    currentIndex: currentIndex,
                    avatar: user.photo,
                    bottomText: user.balance.isNotEmpty
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${user.currency.symbol} ',
                                style: currentIndex == index
                                    ? context.theme.bottomNavigationBarTheme.selectedLabelStyle?.copyWith(fontWeight: FontWeight.w700)
                                    : context.theme.bottomNavigationBarTheme.unselectedLabelStyle?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                user.balance,
                                style: currentIndex == index
                                    ? context.theme.bottomNavigationBarTheme.selectedLabelStyle
                                    : context.theme.bottomNavigationBarTheme.unselectedLabelStyle,
                              ),
                              const SizedBox(width: 2),
                              SvgPicture.asset(
                                LanguageEnum.values.firstWhere((element) => element.locale.languageCode == context.locale.languageCode).icon,
                                width: 12,
                                height: 12,
                              ),
                            ],
                          )
                        : null,
                  ),
                  if (unreadNotificationCount > 0) ...{
                    const NotificationBadge(),
                  }
                ],
              );
            },
          ),
        ),
      );
    }
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: NavBarItem(navBar: AppConstants.navBarSections[index], currentIndex: currentIndex),
      ),
    );
  }
}
