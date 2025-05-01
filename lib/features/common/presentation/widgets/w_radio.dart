import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class WRadio<T> extends StatelessWidget {
  final T value;
  final T groupValue;
  final ValueChanged<T> onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final double size;

  const WRadio({
    required this.onChanged,
    required this.value,
    required this.groupValue,
    this.activeColor,
    this.inactiveColor,
    this.size = 22,
    super.key,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          onChanged(value);
        },
        child: AnimatedContainer(
          duration: AppConstants.animationDuration,
          height: size,
          width: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(
              color: value == groupValue
                  ? activeColor ?? context.theme.primaryColor
                  : (inactiveColor ?? context.theme.unselectedWidgetColor),
              width: value == groupValue ? 2 : 1,
            ),
            shape: BoxShape.circle,
            color: Colors.transparent,
          ),
          child: AnimatedContainer(
            duration: AppConstants.animationDuration,
            height: value == groupValue ? (size * .52) : 0,
            width: value == groupValue ? (size * .52) : 0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: value == groupValue ? activeColor ?? context.theme.primaryColor : Colors.transparent,
            ),
          ),
        ),
      );
}
