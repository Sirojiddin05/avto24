import 'dart:ui';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';

enum ConnectorStatus {
  free(title: NavigatorLocaleKeys.free, color: AppColors.deepSkyBlue, icon: _free),
  busy(title: NavigatorLocaleKeys.busy, color: AppColors.jungleMist, icon: _busy),
  booked(title: NavigatorLocaleKeys.busy, color: AppColors.jungleMist, icon: _booked),
  notWorking(title: NavigatorLocaleKeys.does_not_work, color: AppColors.amaranth, icon: _notWorking);

  final String title;
  final Color color;
  final String Function() icon;

  const ConnectorStatus({required this.title, required this.color, required this.icon});

  bool get isFree => this == ConnectorStatus.free;

  bool get isBusy => this == ConnectorStatus.busy;

  bool get isBooked => this == ConnectorStatus.booked;

  bool get isNotWorking => this == ConnectorStatus.notWorking;

  static String _free() => AppConstants.icons.freeStatus;

  static String _busy() => '';

  static String _booked() => '';

  static String _notWorking() => AppConstants.icons.freeStatus;

  static ConnectorStatus fromString(String status) {
    switch (status) {
      case 'Available':
        return ConnectorStatus.free;
      case 'Charging':
        return ConnectorStatus.busy;
      case 'Finishing':
        return ConnectorStatus.busy;
      case 'Reserved':
        return ConnectorStatus.booked;
      case 'SuspendedEVSE':
        return ConnectorStatus.notWorking;
      case 'SuspendedEV':
        return ConnectorStatus.notWorking;
      case 'Faulted':
        return ConnectorStatus.notWorking;
      case 'Preparing':
        return ConnectorStatus.free;
      case 'Unavailable':
        return ConnectorStatus.notWorking;
      default:
        return ConnectorStatus.notWorking;
    }
  }
}
