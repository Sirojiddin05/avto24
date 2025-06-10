import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SupportedCards extends StatelessWidget {
  const SupportedCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: BoxDecoration(
        color: context.themedColors.solitudeToSolitudeO4,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              context.localize(NavigatorLocaleKeys.supported_cards),
              style: context.textTheme.headlineSmall,
            ),
          ),
          Row(
            children: [
              SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.uzcard),
              const SizedBox(width: 8),
              SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.humo),
              const SizedBox(width: 8),
              SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.visa),
              const SizedBox(width: 8),
              SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.mastercard),
            ],
          ),
        ],
      ),
    );
  }
}
