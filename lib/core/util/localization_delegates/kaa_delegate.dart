import 'package:flutter/Material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

class QarakalpakCupertinoLocalizations extends LocalizationsDelegate {
  @override
  bool isSupported(Locale locale) => locale.languageCode == 'kaa';

  @override
  Future load(Locale locale) => load(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate old) => old != this;
}
