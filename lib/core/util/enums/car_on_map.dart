import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';

enum CarOnMap {
  whiteCar(
    package: "package_assets",
    icon: _whiteCarIcon,
    title: NavigatorLocaleKeys.white_car,
    imageOnMap: _whiteCarImage,
  ),
  taxi(
    package: "package_assets",
    icon: _taxiIcon,
    title: NavigatorLocaleKeys.taxi,
    imageOnMap: _taxiImage,
  ),
  blackCar(
    package: "package_assets",
    icon: _blackCarIcon,
    title: NavigatorLocaleKeys.black_car,
    imageOnMap: _blackCarImage,
  ),
  redCar(
    package: "package_assets",
    icon: _redCarIcon,
    title: NavigatorLocaleKeys.red_car,
    imageOnMap: _redCarImage,
  ),
  oper(
    package: "package_assets",
    icon: _operIcon,
    title: NavigatorLocaleKeys.oper,
    imageOnMap: _operImage,
  ),
  sportCar(
    package: "package_assets",
    icon: _sportCarIcon,
    title: NavigatorLocaleKeys.sport_car,
    imageOnMap: _sportCarImage,
  ),
  whiteSuv(
    package: "package_assets",
    icon: _whiteSuvIcon,
    title: NavigatorLocaleKeys.white_suv,
    imageOnMap: _whiteSuvImage,
  );

  const CarOnMap({
    required this.icon,
    required this.title,
    required this.imageOnMap,
    required this.package,
  });

  final String Function() icon;
  final String title;
  final String Function() imageOnMap;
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

  static String _whiteCarImage() => AppConstants.images.whiteCar;

  static String _whiteCarIcon() => AppConstants.images.whiteCarNavigator;

  static String _taxiImage() => AppConstants.images.taxiCar;

  static String _taxiIcon() => AppConstants.images.taxi;

  static String _blackCarIcon() => AppConstants.images.blackCarNavigator;

  static String _blackCarImage() => AppConstants.images.blackCar;

  static String _redCarImage() => AppConstants.images.redCar;

  static String _redCarIcon() => AppConstants.images.redCarNavigator;

  static String _whiteSuvIcon() => AppConstants.images.whiteSuvNavigator;

  static String _whiteSuvImage() => AppConstants.images.whiteSuv;

  static String _operImage() => AppConstants.images.oper;

  static String _operIcon() => AppConstants.images.operNavigator;

  static String _sportCarImage() => AppConstants.images.userIcon;

  static String _sportCarIcon() => AppConstants.images.sportCar;
}
