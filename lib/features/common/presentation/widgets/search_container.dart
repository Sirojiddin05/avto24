import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_tapped_bloc/location_tapped_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/search_history_bloc/search_history_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/pages/search_page.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/search_filter_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/home_tab_controller_provider.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class SearchFilterContainer extends StatefulWidget {
  final EdgeInsets? padding;
  final bool isForMap;

  const SearchFilterContainer({super.key, this.padding, this.isForMap = false});

  @override
  State<SearchFilterContainer> createState() => _SearchFilterContainerState();
}

class _SearchFilterContainerState extends State<SearchFilterContainer> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding ?? EdgeInsets.fromLTRB(12, context.padding.top + 16, 12, 4),
      child: SearchFilterWrapper(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: WCustomTappableButton(
                borderRadius: BorderRadius.circular(7),
                rippleColor: context.themedColors.cyprusToWhite.withAlpha(20),
                onTap: () {
                  Navigator.of(
                    context,
                    rootNavigator: true,
                  ).push(
                    MaterialWithModalsPageRoute(
                      builder: (ctx) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(value: context.read<AuthenticationBloc>()),
                          BlocProvider.value(value: context.read<SearchHistoryBloc>()),
                          BlocProvider.value(value: context.read<LocationTappedBloc>()),
                          BlocProvider.value(value: context.read<LanguageBloc>()),
                        ],
                        child: HomeTabControllerProvider(
                          controller: HomeTabControllerProvider.of(context).controller,
                          child: Theme(data: context.theme, child: SearchPage(isForMap: widget.isForMap)),
                        ),
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.avo24Small),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          context.localize(NavigatorLocaleKeys.search_stations),
                          style: context.textTheme.headlineSmall!.copyWith(color: AppColors.blueBayoux),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SvgPicture.asset(AppIcons.search),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(color: AppColors.blueBayoux),
            width: 0.5,
            height: 24,
          ),
          const FilterWidget()
        ],
      ),
    );
  }
}
