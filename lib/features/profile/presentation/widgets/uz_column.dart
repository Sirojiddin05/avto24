import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UzColumn extends StatelessWidget {
  const UzColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.bigFlag),
        const SizedBox(height: 4),
        SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.bigUz, width: 12)
      ],
    );
  }
}
