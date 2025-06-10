import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ManufacturerItem extends StatelessWidget {
  final VoidCallback onTap;
  final String icon;
  final String package;
  final String title;

  const ManufacturerItem(
      {super.key, required this.onTap, required this.icon, required this.title, required this.package});

  @override
  Widget build(BuildContext context) {
    return WCustomTappableButton(
      onTap: onTap,
      borderRadius: BorderRadius.zero,
      rippleColor: context.theme.primaryColor.withAlpha(30),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
        child: Row(
          children: [
            Container(
              height: 32,
              width: 32,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.zircon),
              ),
              alignment: Alignment.center,
              child: Builder(
                builder: (context) {
                  if (!(icon.contains('https://'))) {
                    if (icon.isEmpty) {
                      return SvgPicture.asset(
                        AppConstants.icons.smallCarPlaceholder,
                        package: package,
                      );
                    }
                    return SvgPicture.asset(icon, package: package);
                  }
                  return SvgPicture.network(icon);
                },
              ),
            ),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.left,
                style: context.theme.textTheme.bodyMedium,
              ),
            ),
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
