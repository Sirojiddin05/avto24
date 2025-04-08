import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

import '../../config/locale_keys.dart';

enum CarOnMap {
  whiteCar(icon: AppIcons.whiteCar, title: NavigatorLocaleKeys.white_car, imageOnMap: AppImages.whiteCar),
  taxi(icon: AppIcons.taxi, title: NavigatorLocaleKeys.taxi, imageOnMap: AppImages.taxiCar),
  blackCar(icon: AppIcons.blackCar, title: NavigatorLocaleKeys.black_car, imageOnMap: AppImages.blackCar),
  redCar(icon: AppIcons.redCar, title: NavigatorLocaleKeys.red_car, imageOnMap: AppImages.redCar),
  oper(icon: AppIcons.oper, title: NavigatorLocaleKeys.oper, imageOnMap: AppImages.oper),
  sportCar(icon: AppIcons.sportCar, title: NavigatorLocaleKeys.sport_car, imageOnMap: AppImages.sportCar),
  whiteSuv(icon: AppIcons.whiteSUV, title: NavigatorLocaleKeys.white_suv, imageOnMap: AppImages.whiteSUV);

  const CarOnMap({
    required this.icon,
    required this.title,
    required this.imageOnMap,
  });

  final String icon;
  final String title;
  final String imageOnMap;

  bool get isWhiteCar => this == CarOnMap.whiteCar;

  bool get isTaxi => this == CarOnMap.taxi;

  bool get isBlackCar => this == CarOnMap.blackCar;

  bool get isRedCar => this == CarOnMap.redCar;

  bool get isOper => this == CarOnMap.oper;

  bool get isSportCar => this == CarOnMap.sportCar;

  bool get isWhiteSuv => this == CarOnMap.whiteSuv;

  static CarOnMap defineType(String key) {
    try {
      final type = CarOnMap.values.firstWhere((element) => element.title == key);
      return type;
    } catch (e) {
      return CarOnMap.sportCar;
    }
  }
}
