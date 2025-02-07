import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/station_category_entity.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class AboutStationBottomSheet extends StatefulWidget {
  const AboutStationBottomSheet({
    super.key,
  });

  @override
  State<AboutStationBottomSheet> createState() => _AboutStationBottomSheetState();
}

class _AboutStationBottomSheetState extends State<AboutStationBottomSheet> {
  late List<StationCategoryEntity> stationTypes;
  late List<StationCategoryEntity> stationStatuses;

  @override
  void initState() {
    super.initState();
    stationTypes = [
      StationCategoryEntity(
        name: context.localize(NavigatorLocaleKeys.station_gasoline),
        icon: AppIcons.stationGasoline,
      ),
      StationCategoryEntity(
        name: context.localize(NavigatorLocaleKeys.station_metan),
        icon: AppIcons.stationMetan,
      ),
      StationCategoryEntity(
        name: context.localize(NavigatorLocaleKeys.station_propan),
        icon: AppIcons.stationPropan,
      ),
      StationCategoryEntity(
        name: context.localize(NavigatorLocaleKeys.station_electric),
        icon: AppIcons.stationElectric,
      ),
      StationCategoryEntity(
        name: context.localize(NavigatorLocaleKeys.station_fast_electric),
        icon: AppIcons.stationFastElectric,
      ),
      StationCategoryEntity(
        name: context.localize(NavigatorLocaleKeys.station_diesel),
        icon: AppIcons.stationDiesel,
      ),
    ];
    stationStatuses = [
      StationCategoryEntity(
        name: context.localize(NavigatorLocaleKeys.station_cheapest),
        icon: AppIcons.stationCheapest,
      ),
      StationCategoryEntity(
        icon: AppIcons.stationHasDiscount,
        name: context.localize(NavigatorLocaleKeys.station_has_discount),
      ),
      StationCategoryEntity(
        icon: AppIcons.stationSimple,
        name: context.localize(NavigatorLocaleKeys.station_simple),
      ),
      StationCategoryEntity(
        icon: AppIcons.stationNotWorking,
        name: context.localize(NavigatorLocaleKeys.station_not_working),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: AnnotatedRegion(
        value: SystemUiOverlayStyle.light.copyWith(
          systemNavigationBarColor: context.themedColors.whiteToCyprus,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQueryData.fromView(View.of(context)).padding.top,
          ),
          child: SheetWrapper(
            color: context.colorScheme.surface,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SheetHeaderWidget(
                  title: context.localize(NavigatorLocaleKeys.information_about_characters),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            context.localize(NavigatorLocaleKeys.station),
                            style: context.textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Divider(
                          color: context.theme.dividerColor,
                          height: 0,
                          indent: 16,
                          thickness: 1,
                        ),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: stationTypes.length,
                          itemBuilder: (context, index) {
                            final stationType = stationTypes[index];
                            return ListTile(
                              leading: Container(
                                width: 50,
                                height: 50,
                                padding: const EdgeInsets.all(4),
                                child: SvgPicture.asset(
                                  stationType.icon,
                                  width: 50,
                                  height: 50,
                                ),
                              ),
                              title: Text(
                                stationType.name,
                                style: context.textTheme.bodyMedium,
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return Divider(
                              color: context.theme.dividerColor,
                              height: 0,
                              indent: 78,
                              thickness: 1,
                            );
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            context.localize(NavigatorLocaleKeys.stations_statuses),
                            style: context.textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Divider(
                          color: context.theme.dividerColor,
                          height: 0,
                          indent: 16,
                          thickness: 1,
                        ),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: stationStatuses.length,
                          itemBuilder: (context, index) {
                            final stationStatus = stationStatuses[index];
                            return ListTile(
                              leading: Container(
                                width: 50,
                                height: 50,
                                padding: const EdgeInsets.all(4),
                                child: SvgPicture.asset(
                                  stationStatus.icon,
                                  width: 50,
                                  height: 50,
                                ),
                              ),
                              title: Text(
                                stationStatus.name,
                                style: context.textTheme.bodyMedium,
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return Divider(
                              color: context.theme.dividerColor,
                              height: 0,
                              indent: 78,
                              thickness: 1,
                            );
                          },
                        ),
                        SizedBox(height: context.padding.bottom + 16)
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
