import 'dart:ui';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

enum LanguageEnum {
  uz(Locale('uz', 'UZ'), "O‘zbekcha", _uz),
  uz_kiril(Locale('ro', 'RO'), "Ўзбекча", _uz),
  ka(Locale('ka', 'KA'), 'Qaraqalpaqsha', _ka),
  en(Locale('en', 'EN'), 'English', _en),
  ru(Locale('ru', 'RU'), 'Русский', _ru);

  final Locale locale;
  final String title;
  final String Function() icon;

  static String _uz() => AppConstants.icons.uzbFlag;

  static String _ka() => AppConstants.icons.kaaFlag;

  static String _en() => AppConstants.icons.engFlag;

  static String _ru() => AppConstants.icons.rusFlag;

  const LanguageEnum(this.locale, this.title, this.icon);
}
