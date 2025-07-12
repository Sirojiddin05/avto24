import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/charge_location_single_entity.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/appeals_list.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/available_maps_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_close_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:share_plus/share_plus.dart';

class ActionSheet extends StatelessWidget {
  final ChargeLocationSingleEntity location;

  const ActionSheet({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.dark.copyWith(
        systemNavigationBarColor: context.theme.scaffoldBackgroundColor,
      ),
      child: SheetWrapper(
        color: context.colorScheme.primaryContainer,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SheetHeadContainer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8, left: 16),
                    child: Text(
                      '${location.vendor.name} "${location.name}"',
                      style: context.textTheme.displayMedium,
                    ),
                  ),
                ),
                SheetCloseButton(
                  onTap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const SizedBox(width: 16),
                WButton(
                  onTap: () async {
                    Navigator.pop(context);
                    await Share.share(
                        '${location.vendor.name} "${location.name}"\n${AppConstants.shareUrl}vendor/${location.vendor.id}/location/${location.id}');
                  },
                  color: AppColors.sun.withOpacity(0.18),
                  rippleColor: AppColors.sun.withAlpha(30),
                  padding: const EdgeInsets.all(7),
                  child: SvgPicture.asset(
                    PackageIcons.shareIcon,
                    package: AppConstants.packageImage,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: WButton(
                    onTap: () async {
                      final maps = await MapLauncher.installedMaps;
                      final destinationLat = location.latitude;
                      final destinationLong = location.longitude;
                      Navigator.pop(context);
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        useRootNavigator: true,
                        builder: (ctx) {
                          return BlocProvider.value(
                            value: context.read<LanguageBloc>(),
                            child: AvailableMapsSheet(
                              availableMaps: maps,
                              coordinates: Coords(
                                double.tryParse(destinationLat) ?? 0,
                                double.tryParse(destinationLong) ?? 0,
                              ),
                              title: location.vendor.name + location.name,
                              description: location.address,
                            ),
                          );
                        },
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          PackageIcons.route,
                          package: AppConstants.packageImage,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          context.localize(NavigatorLocaleKeys.route),
                          style: context.textTheme.bodySmall?.copyWith(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                WButton(
                  onTap: () {
                    if (context.read<AuthenticationBloc>().state.authenticationStatus.isAuthenticated) {
                      Navigator.pop(context);
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        enableDrag: true,
                        backgroundColor: Colors.transparent,
                        builder: (ctx) => MultiBlocProvider(
                          providers: [
                            BlocProvider.value(
                              value: context.read<LanguageBloc>(),
                            ),
                            BlocProvider.value(
                              value: context.read<ThemeSwitcherBloc>(),
                            ),
                          ],
                          child: AppealsList(
                            location: location.id,
                            stationType: 'charger',
                          ),
                        ),
                      );
                    } else {
                      showLoginSheet(context, onConfirm: () {
                        context.read<AuthenticationBloc>().add(CallLoginEvent());
                      });
                    }
                  },
                  padding: const EdgeInsets.all(7),
                  rippleColor: AppColors.amaranth.withAlpha(30),
                  color: AppColors.amaranth.withOpacity(0.18),
                  child: SvgPicture.asset(PackageIcons.compliance, package: AppConstants.packageImage),
                ),
                const SizedBox(width: 16),
              ],
            ),
            SizedBox(
              height: context.padding.bottom + 12,
            )
          ],
        ),
      ),
    );
  }
}
