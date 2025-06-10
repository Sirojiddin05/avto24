import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PresentSheetHeader extends StatelessWidget {
  final String title;
  final EdgeInsets? paddingOfCloseIcon;
  final double? titleFotSize;
  final VoidCallback? onCloseTap;
  final bool hasCloseIcon;
  final bool isTitleCentered;

  const PresentSheetHeader(
      {super.key,
      required this.title,
      this.paddingOfCloseIcon,
      this.titleFotSize,
      this.onCloseTap,
      this.hasCloseIcon = true,
      this.isTitleCentered = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (isTitleCentered) const Spacer() else const SizedBox(width: 16),
        Text(
          title,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        if (hasCloseIcon)
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: onCloseTap ?? () => Navigator.pop(context),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: paddingOfCloseIcon ?? const EdgeInsets.all(16),
                  child: SvgPicture.asset(AppConstants.icons.closeBoldGrey, package: AppConstants.packageImage),
                ),
              ),
            ),
          )
        else
          const Spacer()
      ],
    );
  }
}
