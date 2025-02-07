import 'dart:io';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_tapped_bloc/location_tapped_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/info_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/charge_location_cards_loader.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/charge_location_item.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/list_fuel_card.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/home_tab_controller_provider.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:vibration/vibration.dart';

class LocationsList extends StatelessWidget {
  const LocationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<FilterBloc, FilterState>(
          buildWhen: (o, n) {
            final isStatusesChanged = o.statuses != n.statuses;
            final isPetrolTypesChanged = o.petrolTypes != n.petrolTypes;
            final isOtherFuelTypesChanged = o.otherFuelTypes != n.otherFuelTypes;
            return isStatusesChanged || isPetrolTypesChanged || isOtherFuelTypesChanged;
          },
          builder: (context, state) {
            final isActive = state.isFilterActive;
            return AnimatedCrossFade(
              firstChild: InfoContainer(
                infoText: context.localize(NavigatorLocaleKeys.filter_is_active),
                color: AppColors.geyser.withOpacity(0.32),
                iconColor: AppColors.taxBreak,
                margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                suffix: WButton(
                  height: 32,
                  rippleColor: AppColors.cyprus.withAlpha(10),
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                  text: context.localize(NavigatorLocaleKeys.clear),
                  textStyle: context.textTheme.bodySmall!.copyWith(fontSize: 12),
                  color: context.colorScheme.primaryContainer,
                  onTap: () {
                    context.read<FilterBloc>().add(FilterClearedEvent());
                  },
                ),
              ),
              secondChild: SizedBox(width: MediaQuery.sizeOf(context).width),
              crossFadeState: isActive ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              duration: AppConstants.animationDuration,
            );
          },
        ),
        Expanded(
          child: BlocBuilder<LocationsBloc, LocationsState>(
            buildWhen: (o, n) => o.getChargeLocationsStatus != n.getChargeLocationsStatus || o.locations != n.locations,
            builder: (context, state) {
              if (state.getChargeLocationsStatus.isInProgress) {
                return const ChargeLocationCardsLoader();
              } else if (state.getChargeLocationsStatus.isSuccess) {
                if (state.locations.isEmpty) {
                  return Center(
                    child: EmptyStateWidget(
                      title: context.localize(NavigatorLocaleKeys.there_are_not_stations),
                      subtitle: context.localize(NavigatorLocaleKeys.there_is_nothing_here_yet),
                      icon: AppImages.emptyStation,
                    ),
                  );
                }
                final itemNumber = state.locations.length;
                return RefreshIndicator.adaptive(
                  backgroundColor: context.colorScheme.primaryContainer,
                  onRefresh: () async {
                    if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                      Vibration.vibrate(amplitude: 32, duration: 40);
                    } else if (Platform.isIOS) {
                      HapticFeedback.lightImpact();
                    }
                    context.read<LocationsBloc>().add(const GetLocationsEvent());
                  },
                  child: Paginator(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom),
                    paginatorStatus: FormzSubmissionStatus.success,
                    itemCount: itemNumber,
                    fetchMoreFunction: () {
                      context.read<LocationsBloc>().add(const GetMoreLocationsEvent());
                    },
                    hasMoreToFetch: state.fetchMore,
                    itemBuilder: (ctx, index) {
                      final location = state.locations[index];
                      if (location.type == LocationType.FUEL.name) {
                        return FuelLocationCard(
                          key: ValueKey(location.commonStationId),
                          location: location,
                          highlightedTitle: state.searchPattern,
                          onTap: () {
                            HomeTabControllerProvider.of(context).controller.animateTo(0);
                            context.read<LocationTappedBloc>().add(NewLocationTappedEvent(location));
                          },
                        );
                      }
                      return ChargeLocationCard(
                        location: location,
                        onTap: () {
                          HomeTabControllerProvider.of(context).controller.animateTo(0);
                          context.read<LocationTappedBloc>().add(NewLocationTappedEvent(location));
                        },
                      );
                    },
                    separatorBuilder: (ctx, index) => const SizedBox(height: 16),
                  ),
                );
              } else if (state.getChargeLocationsStatus.isFailure) {
                return Center(
                  child: Text(context.localize(NavigatorLocaleKeys.failure_in_loading)),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
