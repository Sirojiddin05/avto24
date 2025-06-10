import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';

class ClearFieldButton extends StatelessWidget {
  final VoidCallback onClear;

  const ClearFieldButton({
    super.key,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return WScaleAnimation(
      onTap: onClear,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SvgPicture.asset(AppConstants.icons.clearRounded, package: AppConstants.packageImage),
      ),
    );
  }
}
