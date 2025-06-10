import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class ChevronBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  final EdgeInsets? padding;

  const ChevronBackButton({super.key, this.onTap, this.padding});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: padding ?? const EdgeInsets.all(16),
        child: SvgPicture.asset(
          package: AppConstants.packageImage,
          AppConstants.icons.chevronLeftBlack,
          color: context.themedColors.cyprusToTaxBreak,
        ),
      ),
    );
  }
}
