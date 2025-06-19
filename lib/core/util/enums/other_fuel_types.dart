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

  static String _methaneSelect() => PackageIcons.selectedMetan;

  static String _methaneUnSelect() => PackageIcons.unselectedMetan;

  static String _propaneUnSelect() => PackageIcons.unselectedMetan;

  static String _propaneSelect() => PackageIcons.selectedPropan;

  static String _dieselSelect() => PackageIcons.selectedDiesel;

  static String _dieselUnSelect() => PackageIcons.unselectedDiesel;

  static String _dieselUnSelectWinter() => PackageIcons.unselectedDiesel;

  static String _dieselSelectWinter() => PackageIcons.selectedDiesel;

  static String _chargingSelectStations() => PackageIcons.selectedChargingStations;

  static String _chargingUnSelectStations() => PackageIcons.unSelectedChargingStations;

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
