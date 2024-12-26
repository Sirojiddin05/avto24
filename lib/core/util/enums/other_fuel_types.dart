import 'dart:ui';

import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

enum OtherFuelTypes {
  methane(
    LocaleKeys.gas_metan,
    AppIcons.selectedPropan,
    AppIcons.unSelectedPropan,
    AppColors.limeGreen1,
    'METHANE',
  ),
  propane(
    LocaleKeys.gas_propan,
    AppIcons.selectedMetan,
    AppIcons.unSelectedMetan,
    AppColors.internationOrange,
    'PROPANE',
  ),
  diesel(
    LocaleKeys.diesel,
    AppIcons.diesel,
    AppIcons.unSelectedDiesel,
    AppColors.dodgerBlue,
    'DIESEL',
  ),
  dieselWinter(
    LocaleKeys.diesel_winter,
    AppIcons.diesel,
    AppIcons.unSelectedDiesel,
    AppColors.dodgerBlue,
    'DIESEL_WINTER',
  ),
  chargingStations(
    LocaleKeys.charging_stations,
    AppIcons.selectedChargingStations,
    AppIcons.unSelectedChargingStations,
    AppColors.limeGreen1,
    'CHARGING_STATIONS',
  );

  final String title;
  final String selectedIcon;
  final String unselectedIcon;
  final Color selectedColor;
  final String key;

  const OtherFuelTypes(
    this.title,
    this.selectedIcon,
    this.unselectedIcon,
    this.selectedColor,
    this.key,
  );

  static String getTitleFromKey(String key) {
    for (var item in OtherFuelTypes.values) {
      if (item.key == key) {
        return item.title;
      }
    }
    return '';
  }

  static String getIcon(String key, bool isActive) {
    for (var item in OtherFuelTypes.values) {
      if (item.key == key) {
        if (isActive) {
          return item.selectedIcon;
        }
        return item.unselectedIcon;
      }
    }
    return '';
  }
}
