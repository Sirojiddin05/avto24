import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CheapestBadge extends StatelessWidget {
  const CheapestBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      margin: EdgeInsets.only(top: 2),
      padding: EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.cyprus,
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppConstants.icons.cheapest, package: AppConstants.packageImage, width: 12, height: 12),
          const SizedBox(width: 2),
          Text(
            context.localize(NavigatorLocaleKeys.cheapest),
            style: context.textTheme.bodyMedium?.copyWith(fontSize: 12, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}
