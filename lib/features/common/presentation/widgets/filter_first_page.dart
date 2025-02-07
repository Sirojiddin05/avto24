import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_active_badge.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_category_title.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_count_badge.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/fuel_type_item.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/station_status_switches.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class FilterFirstPage extends StatefulWidget {
  final ScrollController controller;

  const FilterFirstPage({super.key, required this.controller});

  @override
  State<FilterFirstPage> createState() => _FilterFirstPageState();
}

class _FilterFirstPageState extends State<FilterFirstPage> {
  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: SingleChildScrollView(
        controller: widget.controller,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 4, 6),
              child: FilterCategoryTitle(title: context.localize(NavigatorLocaleKeys.fuel_types)),
            ),
            FuelTypeItem(
              onTap: () {
                context.read<FilterBloc>().add(const SetSecondPageType(page: 0));
              },
              icon: AppIcons.electricStation,
              title: context.localize(NavigatorLocaleKeys.electric_stations),
              rippleBaseColor: AppColors.limeGreen1,
              badge: BlocBuilder<FilterBloc, FilterState>(
                buildWhen: (o, n) {
                  final oldStateCount = o.temporaryConnectorTypes.length + o.temporaryPowerTypes.length;
                  final newStateCount = n.temporaryConnectorTypes.length + n.temporaryPowerTypes.length;
                  final areChargersChanged = o.temporaryOtherFuelTypes.contains(OtherFuelTypes.chargingStations.key) !=
                      n.temporaryOtherFuelTypes.contains(OtherFuelTypes.chargingStations.key);
                  return oldStateCount != newStateCount || areChargersChanged;
                },
                builder: (context, state) {
                  final count = state.temporaryPowerTypes.length + state.temporaryConnectorTypes.length;
                  final areChargersActive = state.temporaryOtherFuelTypes.contains(OtherFuelTypes.chargingStations.key);
                  return AnimatedSwitcher(
                    duration: AppConstants.animationDuration,
                    transitionBuilder: (child, anim) {
                      return ScaleTransition(
                        scale: anim,
                        alignment: const Alignment(0.7, 0),
                        child: child,
                      );
                    },
                    child: areChargersActive ? FilterActiveBadge(count: count) : const SizedBox(),
                  );
                },
              ),
            ),
            Divider(color: context.theme.dividerColor, thickness: 1, height: 1, indent: 68),
            FuelTypeItem(
              onTap: () {
                context.read<FilterBloc>().add(const SetSecondPageType(page: 1));
              },
              icon: AppIcons.selectedGasoline,
              title: context.localize(NavigatorLocaleKeys.gasoline),
              rippleBaseColor: AppColors.dodgerBlue,
              badge: BlocBuilder<FilterBloc, FilterState>(
                buildWhen: (o, n) {
                  final oldStateCount = o.temporaryPetrolTypes.length;
                  final newStateCount = n.temporaryPetrolTypes.length;
                  return oldStateCount != newStateCount;
                },
                builder: (context, state) {
                  final count = state.temporaryPetrolTypes.length;
                  return AnimatedSwitcher(
                    duration: AppConstants.animationDuration,
                    transitionBuilder: (child, anim) {
                      return ScaleTransition(
                        scale: anim,
                        child: child,
                      );
                    },
                    child: count > 0 ? FilterCountBadge(count: count) : const SizedBox(),
                  );
                },
              ),
            ),
            Divider(
              color: context.theme.dividerColor,
              thickness: 1,
              height: 1,
              indent: 68,
            ),
            BlocBuilder<FilterBloc, FilterState>(
              buildWhen: (previous, current) => previous.temporaryOtherFuelTypes != current.temporaryOtherFuelTypes,
              builder: (ctx, state) {
                return Column(
                  children: List.generate(
                    OtherFuelTypes.values.length - 1,
                    (index) {
                      final fuelType = OtherFuelTypes.values[index];
                      final isSelected = state.temporaryOtherFuelTypes.contains(fuelType.key);
                      return WSwitchTile(
                        title: fuelType.title.tr(),
                        isSelectedDefault: isSelected,
                        hasDivider: index != OtherFuelTypes.values.length - 2,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        includeIcon: true,
                        icon: AnimatedCrossFade(
                          crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                          firstChild: SvgPicture.asset(fuelType.selectedIcon, width: 40, height: 40),
                          secondChild: SvgPicture.asset(fuelType.unselectedIcon, width: 40, height: 40),
                          duration: const Duration(milliseconds: 300),
                        ),
                        switchColor: fuelType.selectedColor,
                        onSwitch: (val) {
                          context.read<FilterBloc>().add(
                                SelectTemporaryOtherFuelTypeEvent(
                                  otherFuelKey: fuelType.key,
                                ),
                              );
                        },
                      );
                    },
                  ),
                );
              },
            ),
            BlocBuilder<FilterBloc, FilterState>(
              buildWhen: (previous, current) => previous.temporaryStatuses != current.temporaryStatuses,
              builder: (ctx, state) {
                final filterKeys = state.temporaryStatuses;
                return StationStatusSwitches(
                  defaultSelectedStatuses: filterKeys,
                  onChanged: (List<String> value) {
                    context.read<FilterBloc>().add(SelectTemporaryStatusesEvent(statuses: value));
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
