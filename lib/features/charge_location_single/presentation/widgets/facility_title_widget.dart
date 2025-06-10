import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class FacilityTitleWidget extends StatelessWidget {
  final String icon;
  final String title;

  const FacilityTitleWidget({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon.isNotEmpty && icon.contains("https")) ...{
          if (icon.contains("svg")) ...{
            SvgPicture.network(icon, width: 16, height: 16),
          } else ...{
            Image.network(icon, width: 16, height: 16)
          },
          const SizedBox(width: 4),
        } else ...{
          SvgPicture.asset(
            AppConstants.icons.iconPlaceholder,
            package: AppConstants.packageImage,
            width: 16,
            height: 16,
          ),
        },
        const SizedBox(width: 8),
        Text(
          title,
          style: context.textTheme.headlineLarge,
        ),
      ],
    );
  }
}
