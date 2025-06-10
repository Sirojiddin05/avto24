import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_image.dart';

class LogoContainer extends StatelessWidget {
  final String logo;
  final bool isCharger;

  const LogoContainer({
    super.key,
    required this.logo,
    this.isCharger = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      width: 64,
      foregroundDecoration: BoxDecoration(
        border: Border.all(
          color: AppColors.lavender.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: WImage(
        imageUrl: logo,
        fit: BoxFit.fill,
        height: 62,
        width: 62,
        borderRadius: BorderRadius.circular(16),
        errorWidget: Padding(
          padding: const EdgeInsets.all(16),
          child: SvgPicture.asset(logoPlaceHolder, package: AppConstants.packageImage),
        ),
      ),
    );
  }

  String get logoPlaceHolder {
    if (isCharger) {
      return AppConstants.icons.logoPlaceholder;
    }
    return AppConstants.icons.iconPlaceholder;
  }
}
