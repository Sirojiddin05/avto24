import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StationBackgroundImage extends StatelessWidget {
  const StationBackgroundImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 20),
        child: SvgPicture.asset(
          AppConstants.icons.stationBack,
          package: AppConstants.packageImage,
          color: context.themedColors.ghostToblackPearl,
        ),
      ),
    );
  }
}
