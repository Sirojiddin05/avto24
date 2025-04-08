import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/pages/sign_in.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/available_maps_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_close_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/appeals_list.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:share_plus/share_plus.dart';

class FuelActionSheet extends StatelessWidget {
  final FuelLocationSingleEntity fuelDetail;

  const FuelActionSheet({super.key, required this.fuelDetail});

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
                      fuelDetail.name,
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
                    await Share.share('${fuelDetail.name} \nhttps://map.avto-24.uz/en/${fuelDetail.id}');
                  },
                  color: AppColors.sun.withOpacity(0.18),
                  rippleColor: AppColors.sun.withAlpha(30),
                  padding: const EdgeInsets.all(7),
                  child: SvgPicture.asset(AppIcons.shareBig),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: WButton(
                    onTap: () async {
                      final maps = await MapLauncher.installedMaps;
                      final destinationLat = fuelDetail.latitude;
                      final destinationLong = fuelDetail.longitude;
                      Navigator.pop(context);
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        useRootNavigator: true,
                        builder: (ctx) {
                          return AvailableMapsSheet(
                            availableMaps: maps,
                            coordinates: Coords(
                              double.tryParse(destinationLat) ?? 0,
                              double.tryParse(destinationLong) ?? 0,
                            ),
                            title: fuelDetail.name,
                            description: fuelDetail.address,
                          );
                        },
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppIcons.route),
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
                        builder: (context) => BlocProvider.value(
                          value: context.read<LanguageBloc>(),
                          child: FuelAppealsList(
                            location: fuelDetail.commonStationId,
                          ),
                        ),
                      );
                    } else {
                      showLoginSheet(context, onConfirm: () {
                        context.read<AuthenticationBloc>().add(CallLoginEvent());
                        // Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SignInPage()));
                      });
                    }
                  },
                  padding: const EdgeInsets.all(7),
                  rippleColor: AppColors.amaranth.withAlpha(30),
                  color: AppColors.amaranth.withOpacity(0.18),
                  child: SvgPicture.asset(AppIcons.compliance),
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
