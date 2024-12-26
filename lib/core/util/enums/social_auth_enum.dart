import 'dart:ui';

import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';

enum SocialAuthType {
  telegram(AppIcons.telegramWhite, 'Telegram', AppColors.malibu),
  commetaId(AppIcons.commetaID, 'Commeta', AppColors.dodgerBlue2);

  final String icon;
  final String title;
  final Color color;

  const SocialAuthType(this.icon, this.title, this.color);
}
