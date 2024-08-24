import 'dart:ui';

import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';

enum SocialAuthType {
  telegram(AppIcons.telegramWhite, 'Telegram', AppColors.summerSky),
  commetaId(AppIcons.commetaID, 'Commeta', AppColors.dodgerBlue1);

  final String icon;
  final String title;
  final Color color;

  const SocialAuthType(this.icon, this.title, this.color);
}
