import 'dart:ui';

import 'package:i_watt_app/core/config/app_icons.dart';

enum LanguageEnum {
  uz(Locale('uz', 'UZ'), "O‘zbekcha", AppIcons.flagUzb),
  uz_kiril(Locale('ro', 'RO'), "Узбекча", AppIcons.flagUzb),
  ka(Locale('ka', 'KA'), 'Qaraqalpaqsha', AppIcons.flagKaa),
  en(Locale('en', 'EN'), 'English', AppIcons.flagEng),
  ru(Locale('ru', 'RU'), 'Русский', AppIcons.flagRus);

  final Locale locale;
  final String title;
  final String icon;

  const LanguageEnum(this.locale, this.title, this.icon);
}
