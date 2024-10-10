import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:i_watt_app/features/map/presentation/widgets/about_station_bottomsheet.dart';
import 'package:i_watt_app/features/map/presentation/widgets/map_action_widgets.dart';

class MapInfoButton extends StatelessWidget {
  const MapInfoButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MapActionWidgets(
      child: WCustomTappableButton(
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            useRootNavigator: true,
            backgroundColor: Colors.transparent,
            builder: (ctx) {
              return const AboutStationBottomSheet();
            },
          );
        },
        rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SvgPicture.asset(
            AppIcons.info,
            color: context.themedColors.cyprusToBlueBayoux,
          ),
        ),
      ),
    );
  }
}
