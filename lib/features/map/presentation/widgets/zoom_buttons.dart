import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/map_action_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MapZoomButtons extends StatelessWidget {
  const MapZoomButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return MapActionWidgets(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(3),
            child: WCustomTappableButton(
              onTap: () => context.read<MapBloc>().add(const ZoomInEvent()),
              rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: SvgPicture.asset(
                  AppConstants.icons.plus,
                  package: AppConstants.packageImage,
                  width: 24,
                  height: 24,
                  color: context.themedColors.cyprusToBlueBayoux,
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.blueBayoux,
              borderRadius: BorderRadius.circular(1),
            ),
            width: 24,
            height: 1,
          ),
          Padding(
            padding: const EdgeInsets.all(3),
            child: WCustomTappableButton(
              onTap: () => context.read<MapBloc>().add(const ZoomOutEvent()),
              rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: SvgPicture.asset(
                  AppConstants.icons.minus,
                  package: AppConstants.packageImage,
                  width: 24,
                  height: 24,
                  color: context.themedColors.cyprusToBlueBayoux,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
