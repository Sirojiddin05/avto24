import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

enum Gender {
  male(LocaleKeys.males),
  female(LocaleKeys.females);

  final String title;

  const Gender(this.title);
}
