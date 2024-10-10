import 'package:i_watt_app/core/config/app_icons.dart';

extension Rating on num {
  String fullRating() {
    switch (toDouble()) {
      case >= 5:
        return AppIcons.fiveFull;
      case > 4:
        return AppIcons.fiveFull;
      case > 3:
        return AppIcons.fourFull;
      case > 2:
        return AppIcons.threeFull;
      case > 1:
        return AppIcons.twoFull;
      case > 0:
        return AppIcons.oneFull;
      default:
        return AppIcons.empty;
    }
  }
}
