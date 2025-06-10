import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class UserImagePlaceholder extends StatelessWidget {
  const UserImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lillyWhite,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SvgPicture.asset(
        package: AppConstants.packageImage,
        AppConstants.icons.userImagePlaceholder,
      ),
    );
  }
}
