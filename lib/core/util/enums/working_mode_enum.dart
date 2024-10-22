import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

enum WorkingModeEnum {
  all('all', LocaleKeys.all, AppIcons.clockAll, AppIcons.clockAllUnselected),
  open_24_7('is_open_24_7', LocaleKeys.open_24, AppIcons.open_24_7, AppIcons.open_24_7Unselected),
  open('is_open', LocaleKeys.open, AppIcons.open, AppIcons.openUnselected),
  ;

  final String key;
  final String title;
  final String selectedIcon;
  final String unSelectedIcon;

  const WorkingModeEnum(this.key, this.title, this.selectedIcon, this.unSelectedIcon);
}
