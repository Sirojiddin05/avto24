import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';

enum PopUpStatus {
  failure(_failure, AppColors.amaranth),
  success(_success, AppColors.darkTurquoise),
  warning(_failure, AppColors.brightSun);

  const PopUpStatus(this.icon, this.color);

  final String Function() icon;
  final Color color;

  static String _failure() => AppConstants.icons.popFailure;

  static String _success() => AppConstants.icons.popSuccess;

  bool get isFailure => this == PopUpStatus.failure;

  bool get isSuccess => this == PopUpStatus.success;

  bool get isWarning => this == PopUpStatus.warning;
}
