import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';

enum WorkingModeEnum {
  all('all', NavigatorLocaleKeys.all, _allSelect, _allUnSelect),
  open_24_7('is_open_24_7', NavigatorLocaleKeys.open_24, _openFullSelect, _openFullUnSelect),
  open('is_open', NavigatorLocaleKeys.open, _openSelect, _openUnSelect),
  ;

  final String key;
  final String title;
  final String Function() selectedIcon;
  final String Function() unSelectedIcon;

  static String _allSelect() => PackageIcons.clockAll;

  static String _allUnSelect() => PackageIcons.clockAllUnselect;

  static String _openSelect() => PackageIcons.open;

  static String _openUnSelect() => PackageIcons.openUnselected;

  static String _openFullSelect() => PackageIcons.fullTime;

  static String _openFullUnSelect() => PackageIcons.fullTimeUnselected;

  const WorkingModeEnum(this.key, this.title, this.selectedIcon, this.unSelectedIcon);
}
