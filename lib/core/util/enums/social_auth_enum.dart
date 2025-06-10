import 'dart:ui';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

enum SocialAuthType {
  telegram(_telegram, 'Telegram', AppColors.malibu),
  commetaId(_commeta, 'Commeta', AppColors.dodgerBlue2);

  final String Function() icon;
  final String title;
  final Color color;

  static String _telegram() => AppConstants.icons.telegram;

  static String _commeta() => AppConstants.icons.commetaId;

  const SocialAuthType(this.icon, this.title, this.color);
}
