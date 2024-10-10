import 'dart:ui';

import 'package:i_watt_app/core/config/app_icons.dart';

enum LanguageEnum {
  uz(Locale('uz', 'UZ'), "O‘zbekcha", AppIcons.flagUzb),
  uz_kiril(Locale('ro', 'RO'), "Узбекча", AppIcons.flagUzb),
  ka(Locale('ka', 'KA'), 'Qaraqalpaqsha', AppIcons.flagKaa),
  en(Locale('en', 'EN'), 'English', AppIcons.flagEng),
  // zh(Locale('zh', 'ZH'), '中国人', AppIcons.flagZH),
  // ar(Locale('am', 'AM'), 'عربي', AppIcons.flagAr),
  // tg(Locale('ta', 'TA'), 'Тоҷикӣ', AppIcons.flagTg),
  // kk(Locale('kk', 'KK'), 'Қазақ', AppIcons.flagKa),
  // ky(Locale('ky', 'KY'), 'Кыргызча', AppIcons.flagKy),
  // ms(Locale('ms', 'MS'), 'Melayu', AppIcons.flagMs),
  // uk(Locale('uk', 'UK'), 'Українська', AppIcons.flagUk),
  ru(Locale('ru', 'RU'), 'Русский', AppIcons.flagRus);

  final Locale locale;
  final String title;
  final String icon;

  const LanguageEnum(this.locale, this.title, this.icon);
}
