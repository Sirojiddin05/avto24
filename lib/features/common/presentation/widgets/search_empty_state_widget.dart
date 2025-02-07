import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/info_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/home_tab_controller_provider.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class SearchEmptyStateWidget extends StatefulWidget {
  final bool isForMap;

  const SearchEmptyStateWidget({super.key, required this.isForMap});

  @override
  State<SearchEmptyStateWidget> createState() => _SearchEmptyStateWidgetState();
}

class _SearchEmptyStateWidgetState extends State<SearchEmptyStateWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        EmptyStateWidget(
          icon: AppImages.searchEmpty,
          title: context.localize(NavigatorLocaleKeys.nothing_found),
          subtitle: context.localize(NavigatorLocaleKeys.nothing_found_to_your_request),
        ),
        const Spacer(),
        if (widget.isForMap) ...{
          InfoContainer(
            infoText:
                context.localize(NavigatorLocaleKeys.you_can_find_the_nearest_charging_station_by_pressing_the_current_button),
            color: AppColors.dodgerBlue.withOpacity(0.1),
            iconColor: AppColors.dodgerBlue,
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          ),
          WButton(
            onTap: () {
              HomeTabControllerProvider.of(context).controller.animateTo(1);
              Navigator.of(context).pop();
            },
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            padding: const EdgeInsets.all(14),
            height: 48,
            text: context.localize(NavigatorLocaleKeys.find_station),
          ),
          SizedBox(height: context.padding.bottom)
        }
      ],
    );
  }
}
