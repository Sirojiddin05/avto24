import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/features/navigation/domain/entity/nav_bar.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class AppConstants {
  static const String baseUrl = 'https://avto24.uicgroup.tech/api/v1/';
  static const String shareUrl = 'https://app.i-watt.uz/AppRedirect/';
  // static const String CDN_PROD = 'https://cdn.commeta.uz';
  // static const BASE_URL_PROD_REVIEW = 'https://commeta.uz/review/api/v1';
  // static const BASE_URL_PROD_CND_REVIEW = 'https://commeta.uz/cdn/api/v1';
  // static const BASE_URL_PROD_COMMON = 'https://commeta.uz/common/api/v1';

  static const String CDN_PROD = 'https://cdn-dev.commeta.uz';
  static const BASE_URL_PROD_REVIEW = 'https://dev.commeta.uz/review/api/v1';
  static const BASE_URL_PROD_CND_REVIEW = 'https://dev.commeta.uz/cdn/api/v1';
  static const BASE_URL_PROD_COMMON = 'https://dev.commeta.uz/common/api/v1';

  static const reviewVideoMaxSize = 30000000;

  static const Duration animationDuration = Duration(milliseconds: 150);

  static const REVIEW_SHAKING = 'reviewShaking';

  static final List<NavBar> navBarSections = [
    const NavBar(
      title: LocaleKeys.map,
      id: 0,
      selectedIcon: AppIcons.selectedLightning,
      unSelectedIcon: AppIcons.lightning,
    ),
    const NavBar(
      title: LocaleKeys.nearest,
      id: 1,
      selectedIcon: AppIcons.selectedNearest,
      unSelectedIcon: AppIcons.nearest,
    ),
    const NavBar(
      title: LocaleKeys.charging_processes_plural_nominative,
      id: 2,
      selectedIcon: AppIcons.selectedBatteryBack,
      unSelectedIcon: AppIcons.batteryBackground,
    ),
    const NavBar(
      title: LocaleKeys.profile,
      id: 3,
      selectedIcon: AppIcons.selectedUser,
      unSelectedIcon: AppIcons.user,
    ),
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
  static const locationDb = 'charge_locations.db';
  static const locationsTable = 'locations';
}
