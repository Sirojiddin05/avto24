import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:i_watt_app/features/map/presentation/widgets/location__loading_icon.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_action_widgets.dart';

class LocateMeButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool isLoading;

  const LocateMeButton({super.key, required this.onTap, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return MapActionWidgets(
      child: WCustomTappableButton(
        onTap: onTap,
        rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: AnimatedSwitcher(
            duration: AppConstants.animationDuration,
            child: isLoading
                ? AnimatedLocationIcon(color: context.themedColors.cyprusToBlueBayoux)
                : SvgPicture.asset(AppIcons.myLocation, color: context.themedColors.cyprusToBlueBayoux),
          ),
        ),
      ),
    );
  }
}
