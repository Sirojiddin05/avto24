import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelTypeItem extends StatelessWidget {
  final VoidCallback onTap;
  final String icon;
  final String title;
  final Color rippleBaseColor;
  final Widget? badge;
  final String package;

  const FuelTypeItem({
    super.key,
    required this.onTap,
    required this.icon,
    required this.title,
    required this.rippleBaseColor,
    this.badge,
    required this.package,
  });

  @override
  Widget build(BuildContext context) {
    return WCustomTappableButton(
      onTap: onTap,
      borderRadius: BorderRadius.zero,
      rippleColor: rippleBaseColor.withAlpha(30),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            SvgPicture.asset(icon, package: package),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.left,
                style: context.textTheme.headlineMedium,
              ),
            ),
            if (badge != null) ...{
              const SizedBox(width: 2),
              badge!,
              const SizedBox(width: 4),
            },
            SvgPicture.asset(
              AppConstants.icons.chevronRightGrey,
              package: AppConstants.packageImage,
            )
          ],
        ),
      ),
    );
  }
}
