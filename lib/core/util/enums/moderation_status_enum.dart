import 'dart:ui';

import 'package:avto_24_navigator_package/core/config/app_colors.dart';

enum ModerationStatusEnum {
  //pending, approved, rejected
  pending(0, 'В модерации', AppColors.moderationBG),
  approved(1, 'Одобрено', AppColors.moderationApproved),
  rejected(2, 'Отклонено', AppColors.moderationRejected);

  const ModerationStatusEnum(this.status, this.value, this.color);

  final int status;
  final String value;
  final Color color;
}
