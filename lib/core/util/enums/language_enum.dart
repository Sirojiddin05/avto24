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

  static String _uz() => PackageIcons.uzbFlag;

  static String _ka() => PackageIcons.kaaFlag;

  static String _en() => PackageIcons.engFlag;

  static String _ru() => PackageIcons.rusFlag;

  const LanguageEnum(this.locale, this.title, this.icon);
}
