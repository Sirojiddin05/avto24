import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_icons.dart';

class AnonymCheckbox extends StatelessWidget {
  final bool isChecked;
  final Color checkBoxColor;
  final double size;
  final Function(bool) onChanged;
  final String? label;
  final bool isExpanded;
  final TextStyle? style;
  const AnonymCheckbox(
      {required this.isChecked,
      this.size = 20,
      this.checkBoxColor = AppColors.dodgerBlue1,
      super.key,
      required this.onChanged,
      this.style,
      this.label,
      this.isExpanded = false});

  Widget text(BuildContext context) => isExpanded
      ? Expanded(
          child: Text(label!,
              style: style ??
                  Theme.of(context).textTheme.labelLarge!.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.tangaroa,
                      fontFamily: 'Roboto'),
              overflow: TextOverflow.ellipsis))
      : Text(label!,
          style: style ??
              Theme.of(context).textTheme.labelLarge!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.tangaroa,
                  fontFamily: 'Roboto'),
          overflow: TextOverflow.ellipsis);

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(!isChecked),
        child: Row(
          children: [
            AnimatedContainer(
              key: key,
              duration: AppConstants.animationDuration,
              height: size,
              width: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isChecked ? checkBoxColor : AppColors.solitude2,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: isChecked
                      ? checkBoxColor
                      : AppColors.bottomsheetIndicator,
                  width: 1.6,
                ),
              ),
              child: isChecked
                  ? SvgPicture.asset(AppIcons.activeCheckBox)
                  : const SizedBox(),
            ),
            const SizedBox(width: 6),
            label != null ? text(context) : const SizedBox.shrink()
          ],
        ),
      );
}
