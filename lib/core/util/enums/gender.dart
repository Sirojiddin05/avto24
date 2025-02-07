import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

enum Gender {
  male(NavigatorLocaleKeys.males),
  female(NavigatorLocaleKeys.females);

  final String title;

  const Gender(this.title);
}
