import 'package:avto_24_navigator_package/features/navigation/domain/entity/nav_bar.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:package_assets/assets_app.dart';
export 'package:package_assets/assets_app.dart';

import 'locale_keys.dart';

class AppConstants {
  static const BASE_URL_PROD_BUSINESS_PANEL = 'https://dev.commeta.uz/sharh-business';
  static const String baseUrl = 'https://navigator-api.avto-24.uz/api/v1/';
  static const String shareUrl = 'https://navigator-api.avto-24.uz/AppRedirect/';
  static const String commetaCdnProd = 'https://cdn.commeta.uz';
  static const iWattBaseUrl = 'https://xn--ls8h.i-watt.uz/api/v1/';
  static const commetaBaseUrlProd = 'https://commeta.uz/review/api/v1';
  static const commetaProdUrlCdnReview = 'https://commeta.uz/cdn/api/v1';
  static const commetaProdUrlCommon = 'https://commeta.uz/common/api/v1';
  static const reviewVideoMaxSize = 30000000;
  static const Duration animationDuration = Duration(milliseconds: 150);
  static const reviewShaking = 'reviewShaking';
  static const packageName = 'avto_24_navigator_package';
  static const packageImage = 'package_assets';
  static final List<NavBar> navBarSections = [
    NavBar(
      package: AppConstants.packageImage,
      title: NavigatorLocaleKeys.map,
      id: 0,
      selectedIcon: PackageIcons.selectedLightning,
      unSelectedIcon: PackageIcons.lightning,
    ),
    NavBar(
      package: AppConstants.packageImage,
      title: NavigatorLocaleKeys.nearest,
      id: 1,
      selectedIcon: PackageIcons.selectedNearest,
      unSelectedIcon: PackageIcons.nearest,
    ),
    NavBar(
      package: AppConstants.packageImage,
      title: NavigatorLocaleKeys.saved,
      id: 2,
      selectedIcon: PackageIcons.selectedBatteryBack,
      unSelectedIcon: PackageIcons.batteryBack,
    ),
    // const NavBar(
    //   title: LocaleKeys.profile,
    //   id: 3,
    //   selectedIcon: AppIcons.selectedUser,
    //   unSelectedIcon: AppIcons.user,
    // ),
  ];
  static final regionRegexes = [
    RegExp("^[0-9]{2}"), //01M123MM //white  =>0
    RegExp("^[0-9]{2}"), //01123MMM //white =>1
    RegExp("^UN"), //UN0123 //blue  =>2
    RegExp("^CM"), //CMD1234 //green  =>3
    RegExp("^T[0-9]{1}"), //T012345 //green  =>4
    RegExp("^[0-9]{2}"), //01M123456 //green  =>5
    RegExp("^[0-9]{2}"), //01H123456 //orange =>6
  ];
  static final numberRegexes = [
    RegExp("^[0-9]{2}[A-Z]{1}[0-9]{3}[A-Z]{2}\$"), //01M123MM //white
    RegExp("^[0-9]{5}[A-Z]{3}\$"), //01123MMM //white
    RegExp("^UN[0-9]{4}\$"), //UN0123 //blue
    RegExp("^CMD[0-9]{4}\$"), //CMD1234 //green
    RegExp("^T[0-9]{6}\$"), //T012345 //green
    RegExp("^[0-9]{2}M[0-9]{5,6}\$"), //01M123456 //green
    RegExp("^[0-9]{2}H[0-9]{5,6}\$"), //01H123456 //orange
  ];
}
