import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_cupertino_switch.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:vibration/vibration.dart';

class WSwitchTile extends StatelessWidget {
  final String title;
  final bool hasDivider;
  final bool isSelectedDefault;
  final bool includeIcon;
  final Widget? icon;
  final EdgeInsets padding;
  final Color switchColor;
  final Function(bool) onSwitch;

  const WSwitchTile({
    this.isSelectedDefault = false,
    required this.title,
    this.hasDivider = true,
    required this.onSwitch,
    super.key,
    this.includeIcon = false,
    this.switchColor = AppColors.dodgerBlue,
    required this.icon,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        WCustomTappableButton(
          onTap: () async {
            if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
              Vibration.vibrate(amplitude: 32, duration: 40);
            } else if (Platform.isIOS) {
              HapticFeedback.lightImpact();
            }
            onSwitch(!isSelectedDefault);
          },
          borderRadius: BorderRadius.zero,
          rippleColor: switchColor.withAlpha(30),
          child: Container(
            padding: padding,
            child: Row(
              children: [
                if (icon != null) ...{
                  icon!,
                  const SizedBox(width: 16),
                },
                Expanded(
                  child: Text(
                    title,
                    style: context.textTheme.headlineMedium,
                  ),
                ),
                const Spacer(),
                WCupertinoSwitch(
                  onChange: (value) async {
                    if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                      Vibration.vibrate(amplitude: 32, duration: 40);
                    } else if (Platform.isIOS) {
                      HapticFeedback.lightImpact();
                    }
                    onSwitch(value);
                  },
                  isSwitched: isSelectedDefault,
                  activeColor: switchColor,
                )
              ],
            ),
          ),
        ),
        if (hasDivider)
          Divider(color: context.theme.dividerColor, thickness: 1, height: 1, indent: includeIcon ? 68 : 16)
      ],
    );
  }
}
