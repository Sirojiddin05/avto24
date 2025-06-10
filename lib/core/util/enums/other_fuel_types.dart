import 'dart:ui';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';

enum OtherFuelTypes {
  methane(
    NavigatorLocaleKeys.gas_metan,
    _methaneSelect,
    _methaneUnSelect,
    AppColors.limeGreen1,
    'METHANE',
  ),
  propane(
    NavigatorLocaleKeys.gas_propan,
    _propaneSelect,
    _propaneUnSelect,
    AppColors.internationOrange,
    'PROPANE',
  ),
  diesel(
    NavigatorLocaleKeys.diesel,
    _dieselSelect,
    _dieselUnSelect,
    AppColors.dodgerBlue,
    'DIESEL',
  ),
  dieselWinter(
    NavigatorLocaleKeys.diesel_winter,
    _dieselSelectWinter,
    _dieselUnSelectWinter,
    AppColors.dodgerBlue,
    'DIESEL_WINTER',
  ),
  chargingStations(
    NavigatorLocaleKeys.charging_stations,
    _chargingSelectStations,
    _chargingUnSelectStations,
    AppColors.limeGreen1,
    'CHARGING_STATIONS',
  );

  final String title;
  final String Function() selectedIcon;
  final String Function() unselectedIcon;
  final Color selectedColor;
  final String key;

  static String _methaneSelect() => AppConstants.icons.selectedMetan;

  static String _methaneUnSelect() => AppConstants.icons.unselectedMetan;

  static String _propaneUnSelect() => AppConstants.icons.unselectedMetan;

  static String _propaneSelect() => AppConstants.icons.selectedPropan;

  static String _dieselSelect() => AppConstants.icons.selectedDiesel;

  static String _dieselUnSelect() => AppConstants.icons.unselectedDiesel;

  static String _dieselUnSelectWinter() => AppConstants.icons.unselectedDiesel;

  static String _dieselSelectWinter() => AppConstants.icons.selectedDiesel;

  static String _chargingSelectStations() => AppConstants.icons.selectedChargingStations;

  static String _chargingUnSelectStations() => AppConstants.icons.unSelectedChargingStations;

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
          return item.selectedIcon();
        }
        return item.unselectedIcon();
      }
    }
    return '';
  }
}
