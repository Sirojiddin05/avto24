import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/available_maps_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_close_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/appeals_list.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:share_plus/share_plus.dart';

class FuelActionSheet extends StatelessWidget {
  final String locationName;

  const FuelActionSheet({
    super.key,
    required this.locationName,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.dark.copyWith(
        systemNavigationBarColor: context.theme.scaffoldBackgroundColor,
      ),
      child: SheetWrapper(
        color: AppColors.solitude,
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
                      locationName,
                      style: context.textTheme.displayMedium,
                    ),
                  ),
                ),
                SheetCloseButton(
                  onTap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            Divider(color: context.theme.dividerColor, height: 0, thickness: 1),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ColoredBox(
                  color: AppColors.white,
                  child: Column(
                    children: [
                      WCustomTappableButton(
                        onTap: () {
                          Navigator.pop(context,"route");
                        },
                        borderRadius: BorderRadius.zero,
                        rippleColor: AppColors.dodgerBlue.withAlpha(50),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: AppColors.dodgerBlue,
                                ),
                                child: SvgPicture.asset(package: AppConstants.packageImage, PackageIcons.route, width: 20, height: 20),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                context.localize(NavigatorLocaleKeys.route),
                                style: context.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(indent: 48, color: AppColors.solitude1, height: 1),
                      WCustomTappableButton(
                        onTap: () async {
                          Navigator.pop(context,"share");
                        },
                        borderRadius: BorderRadius.zero,
                        rippleColor: AppColors.brightSun2.withAlpha(50),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: AppColors.brightSun2,
                                ),
                                child: SvgPicture.asset(
                                  package: AppConstants.packageImage,
                                  PackageIcons.shareIcon,
                                  width: 20,
                                  height: 20,
                                  colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                context.localize(NavigatorLocaleKeys.share),
                                style: context.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(indent: 48, color: AppColors.solitude1, height: 1),
                      WCustomTappableButton(
                        onTap: () {
                          Navigator.pop(context,"appeal");
                        },
                        borderRadius: BorderRadius.zero,
                        rippleColor: AppColors.amaranth.withAlpha(50),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: AppColors.amaranth,
                                ),
                                child: SvgPicture.asset(
                                  package: AppConstants.packageImage,
                                  PackageIcons.compliance,
                                  width: 20,
                                  height: 20,
                                  colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                context.localize(NavigatorLocaleKeys.to_complain),
                                style: context.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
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
