import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';

enum CarOnMap {
  whiteCar(
    package: "package_assets",
    icon: PackageImages.whiteCarNavigator,
    title: NavigatorLocaleKeys.white_car,
    imageOnMap: PackageImages.whiteCar,
  ),
  taxi(
    package: "package_assets",
    icon: PackageImages.taxi,
    title: NavigatorLocaleKeys.taxi,
    imageOnMap: PackageImages.taxiCar,
  ),
  blackCar(
    package: "package_assets",
    icon: PackageImages.blackCarNavigator,
    title: NavigatorLocaleKeys.black_car,
    imageOnMap: PackageImages.blackCar,
  ),
  redCar(
    package: "package_assets",
    icon: PackageImages.redCarNavigator,
    title: NavigatorLocaleKeys.red_car,
    imageOnMap: PackageImages.redCar,
  ),
  oper(
    package: "package_assets",
    icon: PackageImages.operNavigator,
    title: NavigatorLocaleKeys.oper,
    imageOnMap: PackageImages.oper,
  ),
  sportCar(
    package: "package_assets",
    icon: PackageImages.sportCar,
    title: NavigatorLocaleKeys.sport_car,
    imageOnMap: PackageImages.userIcon,
  ),
  whiteSuv(
    package: "package_assets",
    icon: PackageImages.whiteSuvNavigator,
    title: NavigatorLocaleKeys.white_suv,
    imageOnMap: PackageImages.whiteSuv,
  );

  const CarOnMap({
    required this.icon,
    required this.title,
    required this.imageOnMap,
    required this.package,
  });

  final String icon;
  final String title;
  final String imageOnMap;
  final String package;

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
