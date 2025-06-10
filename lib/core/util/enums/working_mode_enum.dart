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

  static String _allSelect() => AppConstants.icons.clockAll;

  static String _allUnSelect() => AppConstants.icons.clockAllUnselect;

  static String _openSelect() => AppConstants.icons.open;

  static String _openUnSelect() => AppConstants.icons.openUnselected;

  static String _openFullSelect() => AppConstants.icons.fullTime;

  static String _openFullUnSelect() => AppConstants.icons.fullTimeUnselected;

  const WorkingModeEnum(this.key, this.title, this.selectedIcon, this.unSelectedIcon);
}
