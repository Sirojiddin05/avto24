import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/about_station_bottomsheet.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/map_action_widgets.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
              return BlocProvider.value(
                value: context.read<LanguageBloc>(),
                child: Theme(data: context.theme, child: AboutStationBottomSheet()),
              );
            },
          );
        },
        rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SvgPicture.asset(
            AppConstants.icons.info,
            package: AppConstants.packageImage,
            color: context.themedColors.cyprusToBlueBayoux,
          ),
        ),
      ),
    );
  }
}
