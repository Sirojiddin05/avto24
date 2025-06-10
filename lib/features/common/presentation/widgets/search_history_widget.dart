import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/search_history_bloc/search_history_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/tappable_area.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchHistoryWidget extends StatelessWidget {
  final Function(String value) onTap;

  const SearchHistoryWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listenWhen: (previous, next) => previous.authenticationStatus != next.authenticationStatus,
      listener: (context, state) {
        context.read<SearchHistoryBloc>().add(GetSearchHistoryEvent());
      },
      child: BlocBuilder<SearchHistoryBloc, SearchHistoryState>(
        builder: (context, state) {
          if (state.searchHistory.isEmpty) {
            return const SizedBox.shrink();
          }
          final searchHistory = state.searchHistory;
          return Column(
            children: [
              Row(
                children: [
                  const SizedBox(width: 16),
                  Text(
                    context.localize(NavigatorLocaleKeys.recent_requests),
                    style: context.textTheme.headlineLarge,
                  ),
                  const Spacer(),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      showCustomAdaptiveDialog(
                        context,
                        title: context.readLocalize(NavigatorLocaleKeys.clear_search_history),
                        description: "${context.readLocalize(NavigatorLocaleKeys.clear_search_history)}?",
                        cancelStyle: context.textTheme.headlineLarge?.copyWith(
                          fontSize: 17,
                          color: AppColors.dodgerBlue,
                        ),
                        confirmText: context.readLocalize(NavigatorLocaleKeys.clear),
                        confirmStyle: context.textTheme.titleLarge?.copyWith(
                          fontSize: 17,
                          color: AppColors.amaranth,
                        ),
                        onConfirm: () {
                          context.read<SearchHistoryBloc>().add(DeleteAllSearchHistoryEvent());
                        },
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                      child: Text(
                        context.localize(NavigatorLocaleKeys.clear),
                        style: context.textTheme.titleLarge!.copyWith(color: AppColors.amaranth),
                      ),
                    ),
                  )
                ],
              ),
              ...List.generate(
                searchHistory.length,
                (index) => Column(
                  children: [
                    TappableArea(
                      onTap: () => onTap(searchHistory[index].stationName),
                      rippleColor: AppColors.cyprusRipple30,
                      child: Row(
                        children: [
                          const SizedBox(width: 16),
                          SvgPicture.asset(
                            searchHistory[index].stationType == 'FUEL'
                                ? AppConstants.icons.searchHistory
                                : AppConstants.icons.historyIcon,
                            package: AppConstants.packageImage,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              searchHistory[index].stationName,
                              style: context.textTheme.headlineMedium,
                              maxLines: 2,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              showCustomAdaptiveDialog(
                                context,
                                title: context.readLocalize(NavigatorLocaleKeys.search_histories),
                                description: context.read<LanguageBloc>().getHasDynamicValueText(
                                  NavigatorLocaleKeys.delete_single_from_search_history,
                                  ["\"${searchHistory[index].stationName}\""],
                                ),
                                // description: LocaleKeys.delete_single_from_search_history.tr(args: ["\"${searchHistory[index].stationName}\""]),
                                cancelStyle: context.textTheme.headlineLarge?.copyWith(
                                  fontSize: 17,
                                  color: AppColors.dodgerBlue,
                                ),
                                confirmText: context.readLocalize(NavigatorLocaleKeys.delete),
                                confirmStyle: context.textTheme.titleLarge?.copyWith(
                                  fontSize: 17,
                                  color: AppColors.amaranth,
                                ),
                                onConfirm: () {
                                  context
                                      .read<SearchHistoryBloc>()
                                      .add(DeleteSingleSearchHistoryEvent(searchHistory[index].id));
                                },
                              );
                            },
                            behavior: HitTestBehavior.opaque,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: SvgPicture.asset(
                                AppConstants.icons.closeBoldGrey,
                                package: AppConstants.packageImage,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    if (searchHistory.length - 1 != index) ...{
                      Divider(height: 0, thickness: 1, indent: 16, color: context.theme.dividerColor),
                    }
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
