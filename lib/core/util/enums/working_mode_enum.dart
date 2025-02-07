import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

import '../../config/locale_keys.dart';

enum WorkingModeEnum {
  all('all', NavigatorLocaleKeys.all, AppIcons.clockAll, AppIcons.clockAllUnselected),
  open_24_7('is_open_24_7', NavigatorLocaleKeys.open_24, AppIcons.open_24_7, AppIcons.open_24_7Unselected),
  open('is_open', NavigatorLocaleKeys.open, AppIcons.open, AppIcons.openUnselected),
  ;

  final String key;
  final String title;
  final String selectedIcon;
  final String unSelectedIcon;

  const WorkingModeEnum(this.key, this.title, this.selectedIcon, this.unSelectedIcon);
}
